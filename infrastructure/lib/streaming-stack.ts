import * as cdk from 'aws-cdk-lib';
import * as s3 from 'aws-cdk-lib/aws-s3';
import * as cognito from 'aws-cdk-lib/aws-cognito';
import * as iam from 'aws-cdk-lib/aws-iam';
import * as cloudfront from 'aws-cdk-lib/aws-cloudfront';
import * as origins from 'aws-cdk-lib/aws-cloudfront-origins';
import * as medialive from 'aws-cdk-lib/aws-medialive';
import * as mediapackage from 'aws-cdk-lib/aws-mediapackage';
import { Construct } from 'constructs';

export class StreamingStack extends cdk.Stack {
  constructor(scope: Construct, id: string, props?: cdk.StackProps) {
    super(scope, id, props);

    // S3 Bucket for VOD content
    const vodBucket = new s3.Bucket(this, 'VODBucket', {
      bucketName: `streaming-vod-${this.account}-${this.region}-${Date.now()}`,
      versioned: false,
      removalPolicy: cdk.RemovalPolicy.DESTROY,
      cors: [
        {
          allowedMethods: [s3.HttpMethods.GET, s3.HttpMethods.HEAD],
          allowedOrigins: ['*'],
          allowedHeaders: ['*'],
        },
      ],
    });

    // Cognito User Pool for authentication
    const userPool = new cognito.UserPool(this, 'StreamingUserPool', {
      userPoolName: 'streaming-users',
      selfSignUpEnabled: true,
      signInAliases: {
        username: true,
        email: true,
      },
      autoVerify: {
        email: true,
      },
      passwordPolicy: {
        minLength: 8,
        requireLowercase: true,
        requireUppercase: true,
        requireDigits: true,
      },
      removalPolicy: cdk.RemovalPolicy.DESTROY,
    });

    // Cognito User Pool Client
    const userPoolClient = new cognito.UserPoolClient(this, 'StreamingUserPoolClient', {
      userPool,
      authFlows: {
        userPassword: true,
        userSrp: true,
      },
      generateSecret: false,
    });

    // IAM Role for MediaPackage access
    const mediaPackageRole = new iam.Role(this, 'MediaPackageRole', {
      assumedBy: new iam.ServicePrincipal('mediapackage.amazonaws.com'),
      managedPolicies: [
        iam.ManagedPolicy.fromAwsManagedPolicyName('AWSElementalMediaPackageFullAccess'),
      ],
    });

    // IAM Role for MediaLive access
    const mediaLiveRole = new iam.Role(this, 'MediaLiveRole', {
      assumedBy: new iam.ServicePrincipal('medialive.amazonaws.com'),
      managedPolicies: [
        iam.ManagedPolicy.fromAwsManagedPolicyName('AWSElementalMediaLiveFullAccess'),
      ],
    });

    // MediaLive Input Security Group for RTMP
    const inputSecurityGroup = new medialive.CfnInputSecurityGroup(this, 'InputSecurityGroup', {
      whitelistRules: [
        {
          cidr: '0.0.0.0/0', // Allow from anywhere - restrict in production
        },
      ],
    });

    // MediaLive RTMP Push Input (more reliable than pull)
    const mediaLiveInput = new medialive.CfnInput(this, 'RTMPInput', {
      name: 'obs-rtmp-input',
      type: 'RTMP_PUSH',
      inputSecurityGroups: [inputSecurityGroup.ref],
      destinations: [
        {
          streamName: 'stream1',
        },
        {
          streamName: 'stream2', // Backup stream
        },
      ],
    });

    // MediaPackage Channel for HLS output
    const mediaPackageChannel = new mediapackage.CfnChannel(this, 'LiveChannel', {
      id: 'live-streaming-channel',
      description: 'Live streaming channel for HLS output',
    });

    // MediaPackage Origin Endpoint for HLS
    const hlsEndpoint = new mediapackage.CfnOriginEndpoint(this, 'HLSEndpoint', {
      channelId: mediaPackageChannel.id,
      id: 'hls-endpoint',
      description: 'HLS endpoint for live streaming',
      hlsPackage: {
        segmentDurationSeconds: 6,
        playlistWindowSeconds: 60,
        streamSelection: {
          streamOrder: 'ORIGINAL',
        },
      },
    });



    // MediaLive Channel
    const mediaLiveChannel = new medialive.CfnChannel(this, 'LiveStreamingChannel', {
      name: 'live-streaming-channel',
      channelClass: 'SINGLE_PIPELINE', // Cost-effective single pipeline
      roleArn: mediaLiveRole.roleArn,
      inputSpecification: {
        codec: 'AVC',
        resolution: 'HD',
        maximumBitrate: 'MAX_10_MBPS',
      },
      inputAttachments: [
        {
          inputId: mediaLiveInput.ref,
          inputAttachmentName: 'rtmp-attachment',
          inputSettings: {
            sourceEndBehavior: 'LOOP', // Loop on input loss for reliability
            inputFilter: 'AUTO',
            filterStrength: 1,
            deblockFilter: 'ENABLED',
            denoiseFilter: 'ENABLED',
          },
        },
      ],
      destinations: [
        {
          id: 'mediapackage-destination',
          mediaPackageSettings: [
            {
              channelId: mediaPackageChannel.id,
            },
          ],
        },
      ],
      encoderSettings: {
        timecodeConfig: {
          source: 'EMBEDDED',
        },
        audioDescriptions: [
          {
            audioSelectorName: 'Default',
            name: 'audio_1',
            codecSettings: {
              aacSettings: {
                bitrate: 96000,
                codingMode: 'CODING_MODE_2_0',
                inputType: 'NORMAL',
                profile: 'LC',
                rateControlMode: 'CBR',
                rawFormat: 'NONE',
                sampleRate: 48000,
                spec: 'MPEG4',
              },
            },
          },
        ],
        videoDescriptions: [
          {
            name: 'video_1',
            codecSettings: {
              h264Settings: {
                bitrate: 2000000,
                framerateControl: 'SPECIFIED',
                framerateNumerator: 30,
                framerateDenominator: 1,
                gopBReference: 'DISABLED',
                gopClosedCadence: 1,
                gopNumBFrames: 2,
                gopSize: 90,
                gopSizeUnits: 'FRAMES',
                profile: 'BASELINE',
                rateControlMode: 'CBR',
                syntax: 'DEFAULT',
              },
            },
            height: 720,
            width: 1280,
          },
        ],
        outputGroups: [
          {
            name: 'MediaPackage',
            outputGroupSettings: {
              mediaPackageGroupSettings: {
                destination: {
                  destinationRefId: 'mediapackage-destination',
                },
              },
            },
            outputs: [
              {
                outputName: 'Output_1',
                videoDescriptionName: 'video_1',
                audioDescriptionNames: ['audio_1'],
                outputSettings: {
                  mediaPackageOutputSettings: {},
                },
              },
            ],
          },
        ],
      },
    });

    // CloudFront Distribution for content delivery
    const distribution = new cloudfront.Distribution(this, 'StreamingDistribution', {
      defaultBehavior: {
        origin: new origins.S3Origin(vodBucket),
        viewerProtocolPolicy: cloudfront.ViewerProtocolPolicy.REDIRECT_TO_HTTPS,
        cachePolicy: cloudfront.CachePolicy.CACHING_OPTIMIZED,
      },
      additionalBehaviors: {
        '/out/*': {
          origin: new origins.HttpOrigin('mediapackage.amazonaws.com'),
          viewerProtocolPolicy: cloudfront.ViewerProtocolPolicy.REDIRECT_TO_HTTPS,
          cachePolicy: cloudfront.CachePolicy.CACHING_DISABLED,
          allowedMethods: cloudfront.AllowedMethods.ALLOW_GET_HEAD_OPTIONS,
        },
      },
    });

    // Output important values
    new cdk.CfnOutput(this, 'VODBucketName', {
      value: vodBucket.bucketName,
      description: 'S3 bucket for VOD content',
    });

    new cdk.CfnOutput(this, 'UserPoolId', {
      value: userPool.userPoolId,
      description: 'Cognito User Pool ID',
    });

    new cdk.CfnOutput(this, 'UserPoolClientId', {
      value: userPoolClient.userPoolClientId,
      description: 'Cognito User Pool Client ID',
    });

    new cdk.CfnOutput(this, 'CloudFrontDomainName', {
      value: distribution.distributionDomainName,
      description: 'CloudFront distribution domain name',
    });

    new cdk.CfnOutput(this, 'MediaPackageRoleArn', {
      value: mediaPackageRole.roleArn,
      description: 'IAM role ARN for MediaPackage',
    });

    new cdk.CfnOutput(this, 'MediaLiveRoleArn', {
      value: mediaLiveRole.roleArn,
      description: 'IAM role ARN for MediaLive',
    });

    new cdk.CfnOutput(this, 'MediaLiveInputId', {
      value: mediaLiveInput.ref,
      description: 'MediaLive Input ID for RTMP streaming',
    });

    new cdk.CfnOutput(this, 'RTMPEndpoints', {
      value: 'Check AWS Console for MediaLive Input RTMP URLs',
      description: 'RTMP endpoints for OBS Studio - get from AWS Console',
    });

    new cdk.CfnOutput(this, 'MediaLiveChannelId', {
      value: mediaLiveChannel.ref,
      description: 'MediaLive Channel ID',
    });

    new cdk.CfnOutput(this, 'HLSEndpointUrl', {
      value: hlsEndpoint.attrUrl,
      description: 'HLS endpoint URL for playback',
    });

    new cdk.CfnOutput(this, 'MediaPackageChannelId', {
      value: mediaPackageChannel.id,
      description: 'MediaPackage Channel ID',
    });
  }
}