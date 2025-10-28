# 📹 OBS Studio Setup Guide for Live Streaming

## ✅ **MediaLive Status: RUNNING** 
Your AWS MediaLive channel is ready to receive streams!

---

## 🎥 **Step-by-Step OBS Configuration:**

### **Step 1: Configure OBS Stream Settings**

1. **Open OBS Studio**
2. **Go to Settings** (bottom right corner)
3. **Click "Stream" tab**
4. **Configure as follows**:
   - **Service**: `Custom...`
   - **Server**: `rtmp://98.89.188.174:1935/live`
   - **Stream Key**: `live`
   - **Use authentication**: ❌ (unchecked)

### **Step 2: Configure Output Settings**
1. **Go to "Output" tab** in Settings
2. **Set Output Mode**: `Simple`
3. **Video Bitrate**: `2500 Kbps` (or lower for testing)
4. **Audio Bitrate**: `160`
5. **Encoder**: `Software (x264)`

### **Step 3: Configure Video Settings**
1. **Go to "Video" tab** in Settings
2. **Base Resolution**: `1280x720`
3. **Output Resolution**: `1280x720`
4. **FPS**: `30`

### **Step 4: Add Video Source**
1. **Click "+" in Sources** (bottom panel)
2. **Select "Video Capture Device"**
3. **Create New** → Name it "FaceTime Camera"
4. **Select your camera** from Device dropdown
5. **Click OK**

---

## 🚀 **Testing the Stream:**

### **Start Streaming in OBS:**
1. **Click "Start Streaming"** (bottom right)
2. **Wait 10-15 seconds** for the stream to initialize
3. **Check OBS status** - should show green "LIVE" indicator

### **Test Playback:**
You can test the HLS stream in several ways:

#### **Option 1: VLC Media Player**
1. **Download VLC**: https://www.videolan.org/vlc/
2. **Open VLC** → Media → Open Network Stream
3. **Enter URL**: 
   ```
   https://547f72e6652371c3.mediapackage.us-east-1.amazonaws.com/out/v1/7a386436029e4d89990f9b02d6b12619/index.m3u8
   ```
4. **Click Play**

#### **Option 2: Safari Browser (Mac)**
1. **Open Safari**
2. **Enter the HLS URL directly** in address bar:
   ```
   https://547f72e6652371c3.mediapackage.us-east-1.amazonaws.com/out/v1/7a386436029e4d89990f9b02d6b12619/index.m3u8
   ```
3. **Safari should play it natively**

#### **Option 3: Your Web App**
1. **Go to**: http://localhost:3000
2. **Login** with testuser/TestPass123!
3. **Create a stream** - it will show the HLS URL
4. **Click "Watch Stream"** to test the player

---

## 🔍 **Troubleshooting:**

### **If Stream Doesn't Start:**
1. **Check OBS Status Bar** - should show "LIVE" in green
2. **Verify RTMP URL** is exactly: `rtmp://98.89.188.174:1935/live`
3. **Try lower bitrate** (1500 Kbps) if connection issues
4. **Check firewall** - ensure port 1935 is not blocked

### **If Playback Doesn't Work:**
1. **Wait 30-60 seconds** after starting OBS (MediaPackage needs time)
2. **Try VLC first** - it's most reliable for HLS testing
3. **Check browser console** for errors
4. **Verify HLS URL** is accessible

### **Common Issues:**
- **"Connection Failed"**: Check internet connection and RTMP URL
- **"Stream Key Invalid"**: Use exactly `live` as stream key
- **No Video**: Ensure camera permissions are granted to OBS
- **Buffering**: Try lower bitrate or check internet speed

---

## 📊 **Stream Health Monitoring:**

### **In OBS:**
- **Green "LIVE" indicator**: Stream is active
- **Dropped frames**: Should be 0% or very low
- **Bitrate**: Should match your settings

### **AWS Console:**
You can monitor your stream in AWS MediaLive console:
1. Go to AWS MediaLive console
2. Find channel `216017`
3. Check "Health" and "Alerts" tabs

---

## 🎯 **Quick Test Checklist:**

- [ ] OBS shows "LIVE" status
- [ ] Camera feed visible in OBS preview
- [ ] RTMP URL: `rtmp://98.89.188.174:1935/live`
- [ ] Stream Key: `live`
- [ ] Wait 30-60 seconds after starting
- [ ] Test HLS URL in VLC or Safari
- [ ] Check web app player

---

## 💡 **Pro Tips:**

1. **Start with low bitrate** (1500 Kbps) for initial testing
2. **Use VLC for testing** - most reliable HLS player
3. **Wait patiently** - streaming takes 30-60 seconds to initialize
4. **Check AWS costs** - MediaLive charges ~$2.40/hour when running
5. **Stop MediaLive** when not testing to save costs

---

**Ready to go live!** 🎥✨