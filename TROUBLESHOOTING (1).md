# 🔧 AccessiScan Troubleshooting Guide

When the scanner shows "Failed to Scan Website", check the error type and follow the troubleshooting steps below.

## Common Error Types

### ❌ CONNECTION_REFUSED
**What it means:** The server cannot establish a connection to the website.

**Common causes:**
- Website is offline or down
- Website is behind a firewall
- Typo in the URL
- Wrong port number

**Solutions:**
1. ✅ Check the URL spelling carefully
2. ✅ Try accessing the URL directly in your browser first
3. ✅ Wait a few minutes and try again
4. ✅ Add `http://` or `https://` prefix explicitly

**Example:**
```
❌ Wrong:  example.comm (typo)
✅ Right:  example.com
```

---

### 🔍 DNS_ERROR
**What it means:** The domain name cannot be resolved to an IP address.

**Common causes:**
- Domain doesn't exist
- Typo in domain name
- Internet connection issue
- DNS resolver not working

**Solutions:**
1. ✅ Check the domain name for typos
2. ✅ Verify the domain exists by visiting it manually
3. ✅ Try pinging the domain: `ping example.com`
4. ✅ Change DNS to Google (8.8.8.8) or Cloudflare (1.1.1.1)
5. ✅ Restart your router

**Example:**
```
❌ Wrong:  exmple.com (typo)
✅ Right:  example.com
```

---

### 🕐 TIMEOUT
**What it means:** The website took too long to load (over 60 seconds).

**Common causes:**
- Website is very slow
- Poor internet connection
- Website is overloaded
- Large media files loading

**Solutions:**
1. ✅ Check if the website loads in your browser (is it slow?)
2. ✅ Try again in a few minutes (server might be busy)
3. ✅ Check your internet connection speed
4. ✅ Try a different website to verify the scanner works
5. ✅ Close other apps using internet

**Try these test websites:**
- `google.com`
- `github.com`
- `wikipedia.org`

---

### 🔐 SSL_ERROR
**What it means:** There's a problem with the website's security certificate.

**Common causes:**
- Self-signed SSL certificate
- Expired SSL certificate
- Website not properly configured
- Corporate proxy/firewall issues

**Solutions:**
1. ✅ Try with `http://` instead of `https://`
2. ✅ Check if the website has valid HTTPS in your browser
3. ✅ If behind corporate proxy: contact IT support
4. ✅ Try the website from a different network

**Example:**
```
Try both:
- https://example.com
- http://example.com
```

---

### 🚫 ACCESS_FORBIDDEN
**What it means:** The website is blocking automated scanning.

**Common causes:**
- Website has bot protection
- Website detects Puppeteer/headless browser
- Cloudflare protection enabled
- Security firewall blocking automation

**Solutions:**
1. ⚠️ This is normal for some websites
2. ✅ Try scanning other websites to verify tool works
3. ✅ Contact website owner if scanning is needed
4. ✅ Try using a different tool or VPN

**Note:** Many websites intentionally block automated scanning for security. This is expected behavior.

---

### 📍 NOT_FOUND (404 Error)
**What it means:** The webpage could not be found.

**Common causes:**
- Wrong URL path
- Page has been moved or deleted
- Typo in URL

**Solutions:**
1. ✅ Check the URL in your browser first
2. ✅ Verify the exact path is correct
3. ✅ Try the homepage: `example.com` instead of `example.com/old-page`
4. ✅ Check if page was redirected to another URL

**Example:**
```
❌ Wrong:  example.com/about-us (page deleted)
✅ Right:  example.com (homepage)
```

---

### 🌐 PROXY_ERROR
**What it means:** Network configuration or proxy issue.

**Common causes:**
- Behind a corporate proxy/firewall
- VPN not properly configured
- System proxy settings
- Network isolation

**Solutions:**
1. ✅ Check your internet connection
2. ✅ Try on a different network (home WiFi vs. office)
3. ✅ Disable VPN and try again
4. ✅ Contact network administrator if in corporate network
5. ✅ Check device proxy settings

---

### 🕐 NAVIGATION_ERROR
**What it means:** Page failed to load/navigate to the specified URL.

**Common causes:**
- Website blocked automated access
- Page redirects to login/restricted area
- Website requires interaction
- JavaScript errors on site

**Solutions:**
1. ✅ Try accessing in your browser manually
2. ✅ Ensure the website is publicly accessible (not login-required)
3. ✅ Try the home page instead of a specific page
4. ✅ Try a different website

---

## Quick Diagnostic Checklist

```
┌─ Can you access the website in your browser?
│  ├─ YES → Website is accessible to you
│  └─ NO  → Try different network or contact website owner
│
├─ Does the URL have typos?
│  ├─ YES → Correct the typo and try again
│  └─ NO  → Continue
│
├─ Are you behind corporate proxy/firewall?
│  ├─ YES → Contact IT support or use different network
│  └─ NO  → Continue
│
└─ Is your internet connection working?
   ├─ YES → Try a different website (google.com)
   └─ NO  → Restart router or contact ISP
```

---

## Test URLs to Verify Scanner Works

These are popular, accessible websites you can use to test:

| Website | URL | Expected Result |
|---------|-----|-----------------|
| Google | `google.com` | Should scan successfully |
| Wikipedia | `wikipedia.org` | Should scan successfully |
| GitHub | `github.com` | Should scan successfully |
| MDN Web Docs | `developer.mozilla.org` | Should scan successfully |

---

## Advanced Troubleshooting

### Check Server Logs
Look at the terminal/console where you ran `npm start`:
- Errors will show detailed messages
- Look for stack traces with file names and line numbers

### Enable Debug Mode
The server logs all scanning activity. Check:
1. Terminal output when scanner runs
2. Error messages like "TIMEOUT", "DNS_ERROR", etc.
3. Connection details

### Network Testing
From your terminal/command prompt:

**Test if domain exists:**
```bash
ping google.com
```

**Test DNS resolution:**
```bash
nslookup example.com
```

**Test connectivity:**
```bash
curl https://example.com -v
```

---

## Still Not Working?

Try these in order:

1. **Restart Everything**
   ```bash
   # Kill server (Ctrl+C)
   # Restart server
   npm start
   ```

2. **Use a Public Test Website**
   - Try `google.com` to verify scanner works

3. **Check Internet Connection**
   ```bash
   # On Windows
   ipconfig
   
   # On Mac/Linux
   ifconfig
   ```

4. **Update Dependencies**
   ```bash
   npm update
   npm install
   ```

5. **Check if Port 3000 is In Use**
   - Change PORT in `.env`: `PORT=3001`
   - Access at: `http://localhost:3001`

6. **Clear Browser Cache**
   - Clear browser cache and cookies
   - Try accessing in incognito/private mode

---

## Getting Help

When reporting an issue, include:
- ✅ Error message and error type
- ✅ The URL you were scanning
- ✅ Windows/Mac/Linux OS
- ✅ Terminal output from `npm start`
- ✅ Browser type and version
- ✅ Whether you can access the website manually

---

**Remember:** Some websites intentionally block automated scanning tools for security. This is normal and expected.
