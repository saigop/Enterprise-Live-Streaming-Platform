# 📺 RTMP URLs Explained - Real vs Development Mode

## 🎯 **Current Status: Development Mode**

Yes, the RTMP URLs are currently **dummy/mock URLs** for development and testing purposes.

## 🔄 **Two Modes Available:**

### **🧪 Development Mode (Current)**
```
RTMP: rtmp://dev-streaming.localhost:1935/live/streamkey
HLS:  https://dev-streaming.localhost/hls/streamid/index.m3u8
```

**Characteristics:**
- ✅ **No AWS costs** - perfect for testing
- ✅ **Platform functionality works** - create events, streams, start/stop
- ❌ **Won't work with OBS** - these are placeholder URLs
- ✅ **Safe for development** - no accidental charges

### **🎬 Real AWS Mode (Available)**
```
RTMP: rtmp://98.89.188.174:1935/live/streamkey
HLS:  https://547f72e6652371c3.mediapackage.us-east-1.amazonaws.com/out/v1/7a386436029e4d89990f9b02d6b12619/index.m3u8
```

**Characteristics:**
- ✅ **Real RTMP URLs** - work with OBS Studio
- ✅ **Real HLS URLs** - actual video playback
- ✅ **Production ready** - enterprise streaming
- 💰 **AWS costs apply** - ~$2.41/hour per active stream

## 🔧 **How to Switch to Real RTMP URLs:**

### **Option 1: Quick Switch (Recommended)**
```bash
# Switch to real AWS URLs
chmod +x switch-to-real-aws.sh
./switch-to-real-aws.sh

# Switch back to development mode
chmod +x switch-to-dev-mode.sh
./switch-to-dev-mode.sh
```

### **Option 2: Manual Switch**
1. **Edit backend/.env file**
2. **Add or change**: `USE_REAL_AWS=true`
3. **Restart backend**: Kill and restart the server
4. **Test**: Create a stream and check the RTMP URL

## 🧪 **Testing Real RTMP URLs:**

### **Step 1: Switch to Real Mode**
```bash
./switch-to-real-aws.sh
```

### **Step 2: Create a Stream**
1. Go to http://localhost:3000
2. Login with `testuser` / `TestPass123!`
3. Create an event
4. Add a stream to the event
5. Click "Start Stream"

### **Step 3: Get Real RTMP URL**
You'll now see a real RTMP URL like:
```
rtmp://98.89.188.174:1935/live/abc123def
```

### **Step 4: Configure OBS Studio**
1. **Open OBS Studio**
2. **Go to Settings > Stream**
3. **Service**: Custom
4. **Server**: `rtmp://98.89.188.174:1935/live`
5. **Stream Key**: `abc123def` (from the URL)
6. **Click OK**
7. **Start Streaming** in OBS

### **Step 5: Watch the Stream**
- **HLS URL**: Use the provided HLS URL in a video player
- **Frontend**: Click "Watch" button in the stream card

## 💰 **Cost Implications:**

### **Development Mode:**
- **Cost**: $0.00/hour
- **Purpose**: Testing platform functionality
- **Limitation**: No actual streaming

### **Real AWS Mode:**
- **Cost**: ~$2.41/hour per active stream
- **Breakdown**:
  - MediaLive: ~$2.40/hour
  - MediaPackage: ~$0.01/hour
- **Benefits**: Full streaming functionality

## 🎯 **Your AWS Infrastructure:**

Based on your CDK stack, you have:

### **✅ Already Deployed:**
- **MediaLive Channel**: For encoding
- **MediaPackage Channel**: For HLS output
- **RTMP Input**: `rtmp://98.89.188.174:1935/live/test`
- **HLS Output**: `https://547f72e6652371c3.mediapackage.us-east-1.amazonaws.com/...`
- **CloudFront**: For global delivery
- **S3 Bucket**: For VOD content

### **🔄 Multi-Stream Enhancement:**
- **Multiple stream keys**: Each stream gets unique key
- **Independent control**: Start/stop streams individually
- **Scalable**: Create unlimited streams using your infrastructure

## 🚀 **Recommended Workflow:**

### **For Development:**
1. **Use development mode** for building features
2. **Test platform functionality** without costs
3. **Perfect UI/UX** before going live

### **For Testing Real Streaming:**
1. **Switch to real AWS mode**
2. **Test with OBS Studio**
3. **Verify video quality**
4. **Switch back to dev mode** to avoid costs

### **For Production:**
1. **Deploy to production environment**
2. **Use real AWS mode permanently**
3. **Monitor costs and usage**
4. **Scale as needed**

## 🎬 **Summary:**

### **Current State:**
- ✅ **Platform is fully functional**
- ✅ **Development mode active** (no costs)
- ✅ **Real AWS infrastructure deployed**
- ✅ **Easy switch to real URLs**

### **To Get Real RTMP URLs:**
```bash
./switch-to-real-aws.sh
```

### **To Test with OBS:**
1. Switch to real mode
2. Create a stream
3. Copy the RTMP URL
4. Configure OBS
5. Start streaming!

**Your platform supports both development testing and production streaming!** 🎉

---

## 📋 **Quick Commands:**

```bash
# Switch to real AWS (costs apply)
./switch-to-real-aws.sh

# Switch to development mode (no costs)
./switch-to-dev-mode.sh

# Check current mode
grep USE_REAL_AWS backend/.env
```

**The choice is yours - development mode for testing, real mode for actual streaming!** ✨