# 🚀 AWS CDK Deployment Guide - Live Streaming Platform

## 📋 **Overview**

This guide will help you deploy the complete AWS infrastructure for the Live Streaming Platform using AWS CDK in your own AWS account.

## 🏗️ **Infrastructure Components**

The CDK stack will deploy:

- **AWS MediaLive**: Live video encoding and processing
- **AWS MediaPackage**: HLS packaging and delivery
- **Amazon S3**: VOD content storage
- **Amazon CloudFront**: Global content delivery
- **Amazon Cognito**: User authentication
- **IAM Roles**: Service permissions
- **Security Groups**: Network access control

## 📋 **Prerequisites**

### **1. AWS Account Setup**
- AWS Account with administrative access
- AWS CLI installed and configured
- Sufficient permissions for MediaLive, MediaPackage, S3, CloudFront, Cognito

### **2. Development Environment**
- Node.js 18+ installed
- npm or yarn package manager
- AWS CDK CLI installed globally

### **3. Required Tools Installation**

```bash
# Install Node.js (if not installed)
# Download from: https://nodejs.org/

# Install AWS CLI (if not installed)
# Download from: https://aws.amazon.com/cli/

# Install AWS CDK globally
npm install -g aws-cdk

# Verify installations
node --version    # Should be 18+
aws --version     # Should show AWS CLI version
cdk --version     # Should show CDK version
```

## 🔧 **Setup Instructions**

### **Step 1: Configure AWS Credentials**

```bash
# Configure AWS CLI with your account credentials
aws configure

# Enter your credentials:
# AWS Access Key ID: [Your Access Key]
# AWS Secret Access Key: [Your Secret Key]
# Default region name: us-east-1 (recommended)
# Default output format: json
```

### **Step 2: Create Project Structure**

```bash
# Create new directory for the infrastructure
mkdir streaming-platform-infrastructure
cd streaming-platform-infrastructure

# Initialize CDK project
cdk init app --language typescript

# Install additional dependencies
npm install @aws-cdk/aws-medialive @aws-cdk/aws-mediapackage
```

### **Step 3: Replace CDK Stack Code**

Replace the contents of `lib/streaming-platform-infrastructure-stack.ts` with:

```typescript
import * as cdk from 'aws-cdk-lib';
import * as s3 from 'aws-cdk-lib/aws-s3';
import * as cognito from 'aws-cdk-lib/aws-cognito';
import * as iam from 'aws-cdk-lib/aws-iam';
import * as cloudfront from 'aws-cdk-lib/aws-cloudfront';
import * as origins from 'aws-cdk-lib/aws-cloudfront-origins';
import * as medialive from 'aws-cdk-lib/aws-medialive';
import * as mediapackage from 'aws-cdk-lib/aws-mediapackage';
import { Construct } from 'constructs';

export class StreamingPlatformInfrastructureStack extends cdk.Stack {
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

    // MediaLive RTMP Push Input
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
            sourceEndBehavior: 'LOOP',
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

    // RTMP URLs (need to be retrieved from AWS Console after deployment)
    new cdk.CfnOutput(this, 'RTMPInstructions', {
      value: 'Check AWS MediaLive Console for RTMP URLs after deployment',
      description: 'RTMP endpoints will be available in AWS Console',
    });
  }
}
```

## 🚀 **Deployment Steps**

### **Step 1: Bootstrap CDK (First Time Only)**

```bash
# Bootstrap CDK in your AWS account and region
cdk bootstrap

# This creates the necessary S3 bucket and IAM roles for CDK
```

### **Step 2: Build and Deploy**

```bash
# Install dependencies
npm install

# Build the TypeScript code
npm run build

# Preview what will be deployed (optional)
cdk diff

# Deploy the stack
cdk deploy

# Confirm deployment when prompted
# Type 'y' and press Enter
```

### **Step 3: Note the Outputs**

After successful deployment, you'll see outputs like:

```
Outputs:
StreamingPlatformInfrastructureStack.VODBucketName = streaming-vod-123456789-us-east-1-1234567890
StreamingPlatformInfrastructureStack.UserPoolId = us-east-1_abcdefghi
StreamingPlatformInfrastructureStack.UserPoolClientId = 1234567890abcdefghijklmnop
StreamingPlatformInfrastructureStack.MediaLiveChannelId = 1234567
StreamingPlatformInfrastructureStack.HLSEndpointUrl = https://abc123.mediapackage.us-east-1.amazonaws.com/out/v1/def456/index.m3u8
```

**Save these outputs** - you'll need them for the backend configuration.

## 🔧 **Post-Deployment Configuration**

### **Step 1: Get RTMP URLs**

1. **Go to AWS Console** → **MediaLive** → **Inputs**
2. **Find your input** (obs-rtmp-input)
3. **Copy the RTMP URLs** (Primary and Secondary)
4. **Format**: `rtmp://[endpoint]/live/[stream-name]`

### **Step 2: Update Backend Configuration**

Create/update your backend `.env` file:

```bash
# AWS Configuration
AWS_REGION=us-east-1
AWS_ACCESS_KEY_ID=your_access_key
AWS_SECRET_ACCESS_KEY=your_secret_key

# From CDK Outputs
COGNITO_USER_POOL_ID=us-east-1_abcdefghi
COGNITO_CLIENT_ID=1234567890abcdefghijklmnop
S3_VOD_BUCKET=streaming-vod-123456789-us-east-1-1234567890
MEDIAPACKAGE_ROLE_ARN=arn:aws:iam::123456789:role/StreamingPlatformInfrastructureStack-MediaPackageRole...
MEDIALIVE_ROLE_ARN=arn:aws:iam::123456789:role/StreamingPlatformInfrastructureStack-MediaLiveRole...

# Server Configuration
PORT=3001
NODE_ENV=production
JWT_SECRET=your_secure_jwt_secret_here
```

## 💰 **Cost Estimation**

### **Monthly Costs (Approximate)**

| Service | Usage | Cost |
|---------|-------|------|
| MediaLive | 1 channel, 100 hours/month | ~$240 |
| MediaPackage | 1 endpoint, 100 hours/month | ~$1 |
| CloudFront | 100GB data transfer | ~$8.50 |
| S3 | 100GB storage | ~$2.30 |
| Cognito | 10,000 MAU | Free |
| **Total** | | **~$252/month** |

### **Per-Stream Costs**
- **Active streaming**: ~$2.41/hour
- **Stopped streams**: $0/hour
- **Storage**: ~$0.023/GB/month

## 🧹 **Cleanup (When Done Testing)**

To avoid ongoing charges:

```bash
# Destroy the entire stack
cdk destroy

# Confirm destruction when prompted
# Type 'y' and press Enter

# This will delete all resources except:
# - S3 buckets with content (manual deletion required)
# - CloudWatch logs (will expire automatically)
```

## 🔍 **Troubleshooting**

### **Common Issues**

#### **1. CDK Bootstrap Error**
```bash
# If bootstrap fails, try with explicit region
cdk bootstrap aws://ACCOUNT-NUMBER/REGION
```

#### **2. Permission Errors**
- Ensure your AWS user has administrator access
- Check AWS CLI configuration: `aws sts get-caller-identity`

#### **3. MediaLive Deployment Fails**
- MediaLive requires specific IAM permissions
- Ensure the region supports MediaLive (us-east-1, us-west-2, eu-west-1)

#### **4. Resource Limits**
- Check AWS service quotas for MediaLive and MediaPackage
- Request quota increases if needed

### **Verification Steps**

```bash
# Verify AWS CLI access
aws sts get-caller-identity

# Check CDK version
cdk --version

# List deployed stacks
cdk list

# Check stack status
aws cloudformation describe-stacks --stack-name StreamingPlatformInfrastructureStack
```

## 📞 **Support**

### **AWS Resources**
- [AWS CDK Documentation](https://docs.aws.amazon.com/cdk/)
- [MediaLive Documentation](https://docs.aws.amazon.com/medialive/)
- [MediaPackage Documentation](https://docs.aws.amazon.com/mediapackage/)

### **Getting Help**
- AWS Support (if you have a support plan)
- AWS Forums and Stack Overflow
- CDK GitHub repository

## ✅ **Success Checklist**

After deployment, verify:

- [ ] CDK deployment completed successfully
- [ ] All outputs are displayed
- [ ] MediaLive input shows RTMP URLs in AWS Console
- [ ] MediaPackage endpoint is active
- [ ] S3 bucket is created
- [ ] Cognito User Pool is configured
- [ ] CloudFront distribution is deployed

**Your AWS infrastructure is now ready for the Live Streaming Platform!** 🎉

---

## 📋 **Quick Reference**

### **Essential Commands**
```bash
# Deploy
cdk deploy

# Check differences
cdk diff

# Destroy
cdk destroy

# List stacks
cdk list
```

### **Important Files**
- `lib/streaming-platform-infrastructure-stack.ts` - Main stack definition
- `cdk.json` - CDK configuration
- `package.json` - Dependencies

**Share this guide with your team for consistent deployments across AWS accounts!** 🚀