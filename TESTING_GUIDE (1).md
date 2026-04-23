# 🧪 AccessiScan - Complete Testing Guide

A step-by-step guide to test all features of the accessibility scanner.

---

## Phase 1: Setup Verification ✅

### Step 1.1: Verify Installation
```bash
# Check Node.js version
node --version
# Expected: v16 or higher

# Check npm version  
npm --version
# Expected: v7 or higher

# Check if dependencies are installed
npm list express puppeteer axe-core cors dotenv
# Expected: All should be listed with versions
```

### Step 1.2: Verify Server Files
```bash
# Check all required files exist
ls -la
# Should see: server.js, index.html, package.json, .env.example
```

### Step 1.3: Create .env File (Optional)
```bash
# Copy the example file
cp .env.example .env

# Optionally, add Gemini API key (scanner works without it)
# Edit .env and add:
# GEMINI_API_KEY=your-gemini-api-key-here
```

---

## Phase 2: Server Startup ✅

### Step 2.1: Start the Server
```bash
npm start

# Expected output:
# ✅ AccessiScan running at http://localhost:3000
# 📋 WCAG 2.1 Accessibility Scanner with AI Suggestions
```

### Step 2.2: Verify Server is Running
```bash
# In another terminal, test the server
curl http://localhost:3000

# Expected: Should return HTML content (the index.html page)
```

---

## Phase 3: UI Testing 🖥️

### Step 3.1: Open the Web Interface
1. Open your browser (Chrome, Firefox, Safari, Edge)
2. Navigate to: **http://localhost:3000**
3. You should see:
   - ✅ "🚀 AccessiScan" title
   - ✅ Purple gradient background
   - ✅ Input field for URL
   - ✅ "Scan" button
   - ✅ Helpful tip text

### Step 3.2: Test UI Responsiveness
- Resize browser window from small to large
- Verify layout adapts properly
- Check buttons remain clickable
- Verify text is readable at all sizes

### Step 3.3: Test Input Field
- **Try entering different formats:**
  - `google.com` (should work)
  - `https://google.com` (should work)
  - `http://google.com` (should work)
  - Without protocol (should add https://)

---

## Phase 4: Basic Scanning Tests 🔍

### Test 4.1: Successful Scan - Google.com
**Instructions:**
1. Enter: `google.com`
2. Click "Scan"
3. Wait 30-60 seconds for results

**Expected Results:**
- ✅ Loading spinner appears
- ✅ Page finishes loading
- ✅ Results card appears with:
  - WCAG Score (0-100)
  - Compliance Level (A, AA, or AAA)
  - Number of critical/high issues
  - List of issues found

**Verify in results:**
- ✅ Score section shows 4 boxes (WCAG Score, Critical, High, Total)
- ✅ Issues list displays with color-coded severity
- ✅ Each issue has description, WCAG criterion, and fix suggestions

---

### Test 4.2: Successful Scan - GitHub.com
**Instructions:**
1. Enter: `github.com`
2. Click "Scan"
3. Wait for results

**Expected Results:**
- ✅ Scan completes successfully
- ✅ WCAG score displayed (likely 70-90)
- ✅ Some accessibility issues shown
- ✅ Results are different from Google

---

### Test 4.3: Successful Scan - Wikipedia.org
**Instructions:**
1. Enter: `wikipedia.org`
2. Click "Scan"
3. Check results

**Expected Results:**
- ✅ Scan completes
- ✅ Shows accessibility score
- ✅ Lists any issues found

---

## Phase 5: Results Display Testing 📊

### Test 5.1: Verify Score Card
When you see results, verify:
- ✅ **WCAG Score** displays as number (0-100)
- ✅ **Compliance Level** shows (A, AA, AAA, or Below A)
- ✅ **Color indicates** status (green=good, orange=fair, red=critical)
- ✅ **Status text** matches (Excellent, Good, Fair, Critical)

### Test 5.2: Verify Statistics
Check the stats grid shows:
- ✅ **Issues Found** - number of violations
- ✅ **Checks Passed** - number of passed checks

### Test 5.3: Severity Filtering
1. Click "All Issues" button
2. Click "🔴 Critical" button
   - ✅ Only critical issues show
3. Click "🟠 High" button
   - ✅ Only high severity issues show
4. Click "🟡 Medium" button
   - ✅ Only medium severity issues show
5. Click "All Issues" button again
   - ✅ All issues show again

### Test 5.4: Issue Card Details
For each issue card, verify:
- ✅ **Issue ID** (e.g., "image-alt")
- ✅ **Severity Badge** (color-coded)
- ✅ **Description** of the issue
- ✅ **WCAG Level** shown (A, AA, AAA)
- ✅ **WCAG Criterion** (e.g., 1.1.1)
- ✅ **Impact level** shown
- ✅ **Number of affected elements**
- ✅ **Fix section** with suggestions
- ✅ **Learn More link** clickable

### Test 5.5: Code Fix Display
Check that code fixes show:
- ✅ Problem code (marked as wrong)
- ✅ Solution code (marked as correct)
- ✅ Explanation text
- ✅ Proper formatting/syntax highlighting

---

## Phase 6: Error Handling Tests ⚠️

### Test 6.1: Invalid Domain (DNS Error)
**Instructions:**
1. Enter: `thisdoesnotexist1234567890.com`
2. Click "Scan"

**Expected Results:**
- ✅ Error message appears
- ✅ Error type shows: **DNS_ERROR**
- ✅ Troubleshooting tips appear:
  - "Check if the URL is correct"
  - "Try with http:// or https:// prefix"
- ✅ "What to Try" section shows suggestions

### Test 6.2: Timeout Error
**Instructions:**
1. Enter: `httpbin.org/delay/65` (intentionally slow)
2. Click "Scan"
3. Wait over 60 seconds

**Expected Results:**
- ✅ Error card appears after timeout
- ✅ Error type shows: **TIMEOUT**
- ✅ Suggestions include:
  - "The website is taking too long to load"
  - "Check your internet connection"

### Test 6.3: Blank Input
**Instructions:**
1. Leave URL field empty
2. Click "Scan"

**Expected Results:**
- ✅ Alert popup appears
- ✅ Message: "Please enter a URL"
- ✅ No scan initiates

### Test 6.4: Test with Different Error Types
Try these URLs to trigger different errors:

| URL | Expected Error | How to Verify |
|-----|---|---|
| `nonexistent.test` | DNS_ERROR | Error type badge shown |
| `localhost:9999` | CONNECTION_REFUSED | Connection refused message |
| `httpbin.org/status/404` | NOT_FOUND | 404 error message |

---

## Phase 7: Feature Testing 🎯

### Test 7.1: Keyboard Navigation
- Press **Tab** repeatedly
  - ✅ Should navigate through URL input and Scan button
- Press **Enter** in URL field
  - ✅ Should trigger scan (same as clicking button)

### Test 7.2: Loading State
1. Start a scan
2. Before it completes, verify:
   - ✅ Results section is hidden
   - ✅ Loading spinner visible
   - ✅ "Scanning website for accessibility issues..." text shows
   - ✅ Scan button is disabled
3. Wait for results
   - ✅ Loading disappears
   - ✅ Scan button re-enabled

### Test 7.3: URL Formatting
Test various URL formats:
- `example.com` → Should convert to `https://example.com`
- `https://example.com` → Should keep as-is
- `http://example.com` → Should keep as-is
- Enter in URL field and start scan
  - ✅ Scanned URL shown in results matches expected format

### Test 7.4: Results Scroll
1. Get results
2. Scroll to see all issues
   - ✅ Page scrolls smoothly
   - ✅ All issue cards visible
3. Click filter buttons
   - ✅ Results refresh
   - ✅ Page auto-scrolls to issues

---

## Phase 8: Integration Testing 🔗

### Test 8.1: Multiple Scans in Sequence
1. Scan `google.com` → Note the score
2. Click on URL field
3. Clear it and enter `github.com`
4. Scan → Should show different results
5. Verify previous results cleared
   - ✅ Old results no longer visible
   - ✅ New results display correctly

### Test 8.2: Error Recovery
1. Enter invalid URL and scan
   - ✅ Error message shows
2. Enter valid URL in same field
3. Click Scan
   - ✅ Error clears
   - ✅ New scan proceeds normally
   - ✅ Scan button re-enables after completion

### Test 8.3: Browser Back Button
1. Perform a scan
2. With results visible, press browser back button
   - ✅ Should navigate back (browser history works)
3. Press forward button
   - ✅ Page returns to where it was

---

## Phase 9: Performance Testing ⚡

### Test 9.1: Scan Speed
Test scan times with different websites:
1. `google.com` - should complete in 30-90 seconds
2. `github.com` - should complete in 30-90 seconds
3. `wikipedia.org` - should complete in 30-90 seconds

**Acceptable Range:** 30-120 seconds per scan

### Test 9.2: Concurrent Scans
1. Start scan #1 (google.com)
2. While scanning, change URL to github.com
3. Click Scan
   - ✅ New scan request sent
   - ✅ First scan cancelled
   - ✅ Results are from new scan

### Test 9.3: Large Results Display
1. Scan website with many issues (find one)
2. Scroll through all issues
   - ✅ Page remains responsive
   - ✅ No lag when selecting filters
   - ✅ Smooth scrolling

---

## Phase 10: Results Accuracy Testing 🎓

### Test 10.1: Verify Issue Categories
Scan a website and verify:
- ✅ Issues are grouped by severity
- ✅ Critical issues appear first
- ✅ Each issue has proper WCAG criterion
- ✅ Criteria follow WCAG 2.1 standards

### Test 10.2: Cross-Reference WCAG
1. Pick an issue from results
2. Note the criterion (e.g., 1.1.1)
3. Click "Learn More" link
   - ✅ Opens WCAG guideline in new tab
   - ✅ Criterion matches what was shown

### Test 10.3: Verify Fix Suggestions
For common issues:
- **Missing alt text** should suggest: `<img alt="description">`
- **Color contrast** should suggest ratios: `4.5:1`
- **Form labels** should suggest: `<label for="id">`
- ✅ Suggestions are accurate and helpful

---

## Phase 11: Browser Compatibility Testing 🌐

Test with different browsers (if available):

### Chrome/Chromium
- [ ] UI loads correctly
- [ ] Scanning works
- [ ] Results display properly
- [ ] All buttons functional

### Firefox
- [ ] UI loads correctly
- [ ] Scanning works
- [ ] Results display properly
- [ ] All buttons functional

### Safari (Mac)
- [ ] UI loads correctly
- [ ] Scanning works
- [ ] Results display properly

### Edge
- [ ] UI loads correctly
- [ ] Scanning works
- [ ] Results display properly

---

## Phase 12: Server Logs Testing 📋

### Test 12.1: Monitor Console Output
1. Keep terminal visible while scanning
2. Start scan
3. Verify console shows:
   - ✅ `🔍 Scanning: https://example.com`
   - ✅ `📄 Navigating to URL...`
   - ✅ `✅ Page loaded, running accessibility scan...`
4. After completion:
   - ✅ No error messages (for successful scans)
   - ✅ Clear success indicators

### Test 12.2: Error Logging
1. Trigger an error (invalid URL)
2. Check terminal output:
   - ✅ Should show error type (e.g., `DNS_ERROR`)
   - ✅ Should show error message
   - ✅ Should show suggestions provided to user

---

## Phase 13: Accessibility Testing ♿

### Test 13.1: Keyboard-Only Navigation
- Navigate using only **Tab**, **Shift+Tab**, **Enter**
- [ ] Can reach all buttons
- [ ] Can enter input text
- [ ] Can trigger scan
- [ ] Can see results
- [ ] Can use filter buttons

### Test 13.2: Screen Reader Testing (Optional)
If you have a screen reader:
- [ ] Page structure is logical
- [ ] All buttons have labels
- [ ] Error messages are announced
- [ ] Results are read clearly

### Test 13.3: Color Contrast
- [ ] All text readable
- [ ] Error badges visible
- [ ] Buttons have good contrast
- [ ] Text appears in dark mode

---

## Phase 14: Test Results Summary 📝

### Create a Test Report
After testing, document:

```
✅ = PASS
❌ = FAIL
⚠️  = WARNING

UI Testing:
- [ ] Page loads correctly ✅
- [ ] Buttons are clickable ✅
- [ ] Responsive design works ✅

Scanning:
- [ ] Google.com scans successfully ✅
- [ ] GitHub.com scans successfully ✅
- [ ] Results display properly ✅

Error Handling:
- [ ] Invalid domain shows DNS_ERROR ✅
- [ ] Timeout shows TIMEOUT ✅
- [ ] Troubleshooting tips display ✅

Results Display:
- [ ] WCAG score shows correctly ✅
- [ ] Severity filtering works ✅
- [ ] Code fixes display properly ✅

Performance:
- [ ] Scans complete in reasonable time ✅
- [ ] Results display smoothly ✅
- [ ] No crashes or errors ✅
```

---

## Quick Test Checklist 🚀

**Run these 5 tests to verify everything works:**

### Test 1: Basic Scan (5 min)
```
1. Open http://localhost:3000
2. Enter: google.com
3. Click Scan
4. ✅ Get results with score
```

### Test 2: Error Handling (3 min)
```
1. Enter: thisdoesnotexist.test
2. Click Scan
3. ✅ Get error with suggestions
```

### Test 3: Filtering (2 min)
```
1. Get results from google.com
2. Click severity filter buttons
3. ✅ Issues filter correctly
```

### Test 4: Code Fixes (2 min)
```
1. View any issue card
2. Check "How to Fix" section
3. ✅ See before/after code example
```

### Test 5: Learn More (2 min)
```
1. Click "Learn More" link on any issue
2. ✅ Opens WCAG guideline in new tab
```

**Total Time: ~15 minutes** ⏱️

---

## Troubleshooting During Tests

| Problem | Solution |
|---------|----------|
| Port 3000 already in use | Change PORT in .env to 3001 |
| Server crashes | Check terminal for errors, restart with `npm start` |
| Scan never completes | Website may be blocking, try different site |
| Results not showing | Check browser console (F12) for JavaScript errors |
| Can't connect to server | Ensure `npm start` is running in terminal |

---

## Success Criteria ✅

✅ **All basic tests pass** if:
- Server starts without errors
- UI loads and displays correctly
- Can scan 1+ websites successfully
- Results display with WCAG scores
- Errors show helpful suggestions
- Filtering and interactions work

**Congratulations!** Your AccessiScan is ready to use! 🎉
