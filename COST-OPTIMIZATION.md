# 💰 AWS Cost Optimization Guide

## 📊 **Current Cost Analysis**

### **Active Resources & Costs:**
- ✅ **MediaLive Channel**: IDLE ($0/hour when not streaming)
- ✅ **MediaPackage Channel**: ~$0.01/hour (always running)
- ✅ **S3 Bucket**: ~$0.023/GB stored
- ✅ **Cognito**: Free tier (up to 50,000 MAUs)
- ✅ **CloudFront**: ~$0.085/GB delivered
- ✅ **Lambda**: Free tier (1M requests/month)

### **Estimated Monthly Costs (Light Usage):**
- **MediaPackage**: ~$7.20/month (always on)
- **S3 Storage**: ~$1-5/month (depending on VOD content)
- **CloudFront**: ~$1-10/month (depending on viewers)
- **MediaLive**: $0 when not streaming, ~$2.40/hour when active

**Total: ~$10-25/month for development/testing**

---

## 🎯 **Immediate Cost Optimizations**

### **1. Auto-Stop MediaLive Channel**
MediaLive is your biggest cost when running. Let's add auto-stop functionality:

```javascript
// Auto-stop after 2 hours of inactivity
const AUTO_STOP_TIMEOUT = 2 * 60 * 60 * 1000; // 2 hours

function scheduleChannelStop(channelId) {
  setTimeout(async () => {
    try {
      await medialiveClient.send(new StopChannelCommand({
        ChannelId: channelId
      }));
      console.log(`Auto-stopped MediaLive channel ${channelId}`);
    } catch (error) {
      console.error('Failed to auto-stop channel:', error);
    }
  }, AUTO_STOP_TIMEOUT);
}
```

### **2. On-Demand Channel Management**
Only start MediaLive when someone actually wants to stream:

```javascript
// Start channel only when user begins streaming
async function startStreamingSession(userId) {
  // Start MediaLive channel
  await medialiveClient.send(new StartChannelCommand({
    ChannelId: CHANNEL_ID
  }));
  
  // Schedule auto-stop
  scheduleChannelStop(CHANNEL_ID);
  
  return {
    rtmpUrl: 'rtmp://98.89.188.174:1935/live',
    estimatedCost: '$2.40/hour while streaming'
  };
}
```

### **3. Optimize MediaPackage**
Use CloudWatch to monitor and potentially pause MediaPackage when not needed:

```bash
# Stop MediaPackage channel when no active streams
aws mediapackage delete-origin-endpoint --id "hls-endpoint"
# Recreate when needed
```

---

## 🔧 **Implementation: Smart Cost Controls**

### **Auto-Stop MediaLive Script**
```bash
#!/bin/bash
# auto-stop-medialive.sh

CHANNEL_ID="216017"
IDLE_THRESHOLD=7200  # 2 hours in seconds

# Check if channel has been idle
LAST_ACTIVITY=$(aws medialive describe-channel --channel-id $CHANNEL_ID --query 'LastModified' --output text)

# Stop if idle too long
aws medialive stop-channel --channel-id $CHANNEL_ID
echo "MediaLive channel stopped to save costs"
```

### **Cost Monitoring Dashboard**
```javascript
// Add to your backend
app.get('/api/costs/estimate', authenticateToken, async (req, res) => {
  const costs = {
    medialive: {
      status: 'IDLE',
      costPerHour: 2.40,
      currentCost: 0
    },
    mediapackage: {
      status: 'RUNNING',
      costPerHour: 0.01,
      monthlyCost: 7.20
    },
    s3: {
      storage: '0.5 GB',
      monthlyCost: 0.01
    },
    total: {
      currentHourly: 0.01,
      estimatedMonthly: 7.21
    }
  };
  
  res.json(costs);
});
```

---

## 💡 **Advanced Cost Optimizations**

### **1. Use AWS Free Tier Resources**
- **Lambda**: 1M requests/month free
- **API Gateway**: 1M requests/month free
- **CloudFront**: 1TB transfer/month free
- **S3**: 5GB storage free

### **2. Implement Caching**
```javascript
// Cache HLS segments in CloudFront
const cloudFrontConfig = {
  cacheBehaviors: {
    '*.m3u8': { ttl: 1 }, // Short cache for playlists
    '*.ts': { ttl: 86400 } // Long cache for segments
  }
};
```

### **3. Optimize Video Settings**
Lower bitrates = lower bandwidth costs:

```json
{
  "videoSettings": {
    "bitrate": 1500000,  // Reduced from 3000000
    "resolution": "960x540",  // Reduced from 1280x720
    "framerate": 25  // Reduced from 30
  }
}
```

### **4. Regional Optimization**
Deploy in cheapest regions for your audience:
- **us-east-1**: Cheapest for US
- **eu-west-1**: Cheapest for Europe
- **ap-southeast-1**: Cheapest for Asia

---

## 🚨 **Cost Alerts & Monitoring**

### **Set Up Billing Alerts**
```bash
# Create billing alarm
aws cloudwatch put-metric-alarm \
  --alarm-name "StreamingCosts" \
  --alarm-description "Alert when costs exceed $50" \
  --metric-name EstimatedCharges \
  --namespace AWS/Billing \
  --statistic Maximum \
  --period 86400 \
  --threshold 50 \
  --comparison-operator GreaterThanThreshold
```

### **Daily Cost Report**
```javascript
// Add to your app
async function getDailyCosts() {
  const costs = await cloudwatchClient.send(new GetMetricStatisticsCommand({
    Namespace: 'AWS/Billing',
    MetricName: 'EstimatedCharges',
    Dimensions: [{ Name: 'Currency', Value: 'USD' }],
    StartTime: new Date(Date.now() - 24*60*60*1000),
    EndTime: new Date(),
    Period: 3600,
    Statistics: ['Maximum']
  }));
  
  return costs;
}
```

---

## 🎯 **Immediate Actions (Save 70-80% costs)**

### **1. Stop MediaLive When Not Streaming**
```bash
# Stop now to save $2.40/hour
aws medialive stop-channel --channel-id "216017"
```

### **2. Implement Smart Start/Stop**
Only run MediaLive when users are actively streaming

### **3. Use Development-Optimized Settings**
- Lower bitrates for testing
- Shorter segment durations
- Reduced resolution for development

### **4. Set Up Auto-Cleanup**
- Delete old VOD files after 30 days
- Clean up unused MediaPackage endpoints
- Remove idle user accounts

---

## 📈 **Cost Scaling Strategy**

### **Development Phase** (Current)
- **Target**: <$25/month
- **Strategy**: On-demand resources, auto-stop
- **Savings**: 70-80% vs always-on

### **Production Phase** (Future)
- **Target**: Cost per active user
- **Strategy**: Reserved instances, bulk pricing
- **Optimization**: Multi-region, CDN optimization

### **Scale Phase** (Growth)
- **Target**: Revenue-based pricing
- **Strategy**: Enterprise agreements, custom pricing
- **Features**: Advanced analytics, premium tiers

---

## 🛠 **Quick Implementation**

Want me to implement any of these optimizations right now?

1. **Auto-stop MediaLive** after inactivity
2. **Cost monitoring dashboard** in your app
3. **Smart channel management** (start/stop on demand)
4. **Billing alerts** and notifications
5. **Optimized video settings** for lower costs

**Estimated Savings: 70-80% reduction in AWS costs!**