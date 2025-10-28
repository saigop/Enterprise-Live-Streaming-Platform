# 🎥 OBS Studio + AWS MediaConnect Setup Guide

## Why MediaConnect Solves Your Problem

**Current Issue**: OBS → MediaLive direct RTMP connection is unreliable over internet
**Solution**: OBS → MediaConnect → MediaLive provides enterprise-grade reliability

### Benefits of MediaConnect:
- ✅ **Reliable Transport**: Designed for professional live streaming
- ✅ **Network Resilience**: Handles packet loss and jitter automatically
- ✅ **Global Infrastructure**: AWS backbone network reliability
- ✅ **Monitoring**: Built-in stream health monitoring
- ✅ **Security**: Encrypted transport with access controls

## Architecture Flow

```
OBS Studio → RTMP → MediaConnect Flow → MediaLive Channel → MediaPackage → HLS Output
```

## Step 1: Deploy MediaConnect Infrastructure

```bash
./deploy-mediaconnect.sh
```

This creates:
- MediaConnect Flow (receives RTMP from OBS)
- MediaLive Channel (connected to MediaConnect)
- MediaPackage Channel (HLS output)
- Updated CloudFront distribution

## Step 2: Get MediaConnect Ingest Details

After deployment, get the ingest URL:

```bash
# Get MediaConnect Flow details
aws mediaconnect describe-flow --flow-arn <FLOW_ARN_FROM_OUTPUT>
```

Or check AWS Console:
1. Go to AWS MediaConnect
2. Find your flow: "obs-to-medialive-flow"
3. Note the **Ingest IP** and **Port**

## Step 3: Configure OBS Studio

### Stream Settings:
- **Service**: Custom
- **Server**: `rtmp://<MEDIACONNECT_INGEST_IP>:1935/live`
- **Stream Key**: `stream1` (or your preferred key)

### Output Settings:
- **Output Mode**: Advanced
- **Encoder**: x264
- **Rate Control**: CBR
- **Bitrate**: 2000 Kbps (max for HD)
- **Keyframe Interval**: 3 seconds
- **Profile**: baseline
- **Tune**: zerolatency

### Video Settings:
- **Base Resolution**: 1920x1080
- **Output Resolution**: 1280x720 (HD)
- **FPS**: 30

### Audio Settings:
- **Sample Rate**: 48 kHz
- **Channels**: Stereo
- **Bitrate**: 128 kbps

## Step 4: Start Streaming Workflow

### 1. Start MediaLive Channel
```bash
aws medialive start-channel --channel-id <CHANNEL_ID_FROM_OUTPUT>
```

### 2. Wait for Channel to Start (2-3 minutes)
```bash
aws medialive describe-channel --channel-id <CHANNEL_ID>
```
Wait for State: "RUNNING"

### 3. Start OBS Streaming
- Click "Start Streaming" in OBS
- Stream should connect within 10-15 seconds

### 4. Verify Stream Health
Check MediaConnect metrics in AWS Console:
- Source Health
- Bitrate
- Packet Loss

## Step 5: Test HLS Output

Your HLS stream will be available at:
```
https://<MEDIAPACKAGE_ENDPOINT>/out/v1/<CHANNEL_ID>/index.m3u8
```

Test with:
- VLC Media Player
- Your web player
- Mobile devices

## Troubleshooting MediaConnect Issues

### OBS Can't Connect
1. **Check MediaConnect Flow Status**
   ```bash
   aws mediaconnect describe-flow --flow-arn <FLOW_ARN>
   ```
   Status should be "ACTIVE"

2. **Verify Ingest IP**
   - Use the exact IP from MediaConnect console
   - Don't use DNS names

3. **Check Network/Firewall**
   - Ensure port 1935 is open outbound
   - Test from different network if needed

### Stream Starts Then Stops
1. **Check MediaLive Channel**
   ```bash
   aws medialive describe-channel --channel-id <CHANNEL_ID>
   ```

2. **Monitor MediaConnect Health**
   - Check AWS Console for alerts
   - Look for packet loss indicators

3. **OBS Settings**
   - Reduce bitrate if network is unstable
   - Enable "Dynamically change bitrate"

### Poor Stream Quality
1. **Adjust OBS Bitrate**
   - Start with 1500 Kbps, increase gradually
   - Monitor MediaConnect metrics

2. **Check Network Stability**
   - Run speed test
   - Monitor for packet loss

3. **MediaLive Settings**
   - Verify encoder settings match OBS output

## Cost Optimization

### MediaConnect Costs:
- **Active Flow**: ~$0.045/hour when streaming
- **Data Transfer**: ~$0.02/GB
- **Idle Flow**: $0/hour (no charges when not streaming)

### Auto-Stop Script:
```bash
#!/bin/bash
# Stop MediaConnect flow after streaming
aws mediaconnect stop-flow --flow-arn <FLOW_ARN>
aws medialive stop-channel --channel-id <CHANNEL_ID>
```

## Monitoring and Alerts

### CloudWatch Metrics to Monitor:
- MediaConnect Source Health
- MediaLive Input Loss
- MediaPackage Egress Requests

### Set Up Alerts:
1. Go to CloudWatch
2. Create alarms for:
   - MediaConnect packet loss > 1%
   - MediaLive input loss > 30 seconds
   - MediaPackage errors

## Production Recommendations

### Security:
- Restrict MediaConnect source whitelist to your IP
- Use VPC endpoints for internal traffic
- Enable CloudTrail logging

### Reliability:
- Set up dual-pipeline MediaLive for redundancy
- Configure automatic failover
- Monitor stream health continuously

### Performance:
- Use nearest AWS region to your location
- Consider dedicated internet connection
- Implement adaptive bitrate streaming

## Comparison: Direct RTMP vs MediaConnect

| Feature | Direct RTMP | MediaConnect |
|---------|-------------|--------------|
| Reliability | ⚠️ Internet dependent | ✅ Enterprise grade |
| Packet Loss Handling | ❌ No recovery | ✅ Automatic recovery |
| Monitoring | ❌ Limited | ✅ Full metrics |
| Security | ⚠️ Basic | ✅ Encrypted + ACLs |
| Cost | ✅ Free | 💰 ~$0.045/hour |
| Setup Complexity | ✅ Simple | ⚠️ Moderate |

## Next Steps

1. **Deploy the infrastructure** using the script
2. **Configure OBS** with MediaConnect ingest URL
3. **Test streaming** end-to-end
4. **Monitor performance** and adjust settings
5. **Set up alerts** for production use

MediaConnect should solve your OBS connectivity issues by providing a reliable, professional-grade transport layer between OBS and MediaLive.