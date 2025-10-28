# 🎬 Live Stream Embed Guide for Customers

## Quick Start

Your live stream can be embedded in any website using a simple iframe. Here's everything you need:

### 1. Basic Embed Code

```html
<iframe 
  src="https://your-domain.com/embed-player.html?hls=https://547f72e6652371c3.mediapackage.us-east-1.amazonaws.com/out/v1/7a386436029e4d89990f9b02d6b12619/index.m3u8" 
  width="800" 
  height="450" 
  frameborder="0" 
  allowfullscreen 
  allow="autoplay; fullscreen">
</iframe>
```

### 2. Direct HLS URL (Advanced)

For custom video players or mobile apps:
```
https://547f72e6652371c3.mediapackage.us-east-1.amazonaws.com/out/v1/7a386436029e4d89990f9b02d6b12619/index.m3u8
```

## Platform-Specific Instructions

### WordPress
1. Edit your page/post
2. Add a "Custom HTML" block
3. Paste the iframe code
4. Publish

### Squarespace
1. Add a "Code" block to your page
2. Paste the iframe code
3. Save

### Wix
1. Add an "HTML iframe" element
2. Paste the iframe code
3. Adjust size as needed

### React/Vue/Angular
```javascript
// React example
function LiveStream() {
  return (
    <iframe 
      src="https://your-domain.com/embed-player.html?hls=..." 
      width="800" 
      height="450" 
      frameBorder="0" 
      allowFullScreen 
      allow="autoplay; fullscreen"
    />
  );
}
```

## Customization Options

### Size
- Change `width` and `height` attributes
- Use `width="100%"` for responsive design
- Maintain 16:9 aspect ratio (width ÷ height = 1.78)

### Autoplay
Add `&autoplay=true` to the embed URL:
```html
src="https://your-domain.com/embed-player.html?hls=...&autoplay=true"
```

## Stream Status

- **Live**: Stream shows live video when broadcasting
- **Offline**: Shows "Stream Unavailable" message when not broadcasting
- **Starting**: May take 1-2 minutes to start after you begin streaming

## Technical Requirements

### Browser Support
- Chrome, Firefox, Safari, Edge (latest versions)
- Mobile browsers (iOS Safari, Chrome Mobile)
- Smart TV browsers (limited support)

### Network Requirements
- Minimum 1 Mbps download speed for viewers
- HTTPS required for autoplay features

## Troubleshooting

### Stream Not Loading
1. Check if the stream is currently live
2. Refresh the page
3. Try a different browser
4. Check internet connection

### Autoplay Not Working
- Most browsers block autoplay without user interaction
- Users may need to click play button
- Muted autoplay works better than audio autoplay

### Mobile Issues
- Ensure `playsinline` attribute is set (handled automatically)
- Some mobile browsers require user interaction to start video

## Support

For technical support or custom integration help:
- Email: support@your-domain.com
- Documentation: https://your-domain.com/docs
- Test URL: https://your-domain.com/embed-player.html

## Example Integration

Here's a complete HTML page example:

```html
<!DOCTYPE html>
<html>
<head>
    <title>My Live Stream</title>
    <style>
        .stream-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }
        .stream-player {
            width: 100%;
            height: 450px;
            border: none;
        }
    </style>
</head>
<body>
    <div class="stream-container">
        <h1>Live Stream</h1>
        <iframe 
            class="stream-player"
            src="https://your-domain.com/embed-player.html?hls=https://547f72e6652371c3.mediapackage.us-east-1.amazonaws.com/out/v1/7a386436029e4d89990f9b02d6b12619/index.m3u8" 
            allowfullscreen 
            allow="autoplay; fullscreen">
        </iframe>
    </div>
</body>
</html>
```

## API Access (Advanced)

For programmatic access to embed codes:

```bash
# Get embed code via API
curl -X GET "https://your-api.com/api/embed/iframe?width=800&height=450"
```

Response:
```json
{
  "iframeCode": "<iframe src='...' width='800' height='450'></iframe>",
  "hlsUrl": "https://...",
  "embedUrl": "https://..."
}
```