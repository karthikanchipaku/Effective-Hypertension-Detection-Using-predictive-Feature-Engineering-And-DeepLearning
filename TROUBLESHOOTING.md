# HyperWatch AI - Interactive Dashboard Troubleshooting Guide

## 🔴 CRITICAL: Browser Cache Issue

The #1 reason the dashboard appears non-interactive is **browser caching**. The browser is loading an OLD version of the JavaScript file.

### ✅ FIX: Hard Refresh

**Windows/Linux:**
```
Ctrl + Shift + R
```
or
```
Ctrl + F5
```

**Mac:**
```
Cmd + Shift + R
```

### ✅ FIX: Clear Browser Cache Completely

**Chrome/Edge:**
1. Press `F12` to open DevTools
2. Right-click the refresh button
3. Select "Empty Cache and Hard Reload"

**Firefox:**
1. Press `Ctrl + Shift + Delete`
2. Select "Cached Web Content"
3. Click "Clear Now"

---

## 🧪 Test 1: Verify JavaScript is Loading

### Step 1: Open Browser Console
Press `F12` → Click "Console" tab

### Step 2: Check for these messages:
```
✅ [HyperWatch v2.0] Loading...
✅ [HyperWatch v2.0] Initializing...
✅ [HyperWatch v2.0] Ready!
```

### If you DON'T see these messages:

**Problem:** JavaScript file not loading

**Solutions:**
1. Check Network tab (F12 → Network) for `dashboard-v2.js`
2. Look for 404 errors
3. Verify file exists at: `E:\4th year project\hypertension_detection\static\js\dashboard-v2.js`
4. Restart Flask server

---

## 🧪 Test 2: Test Mode Switching

### Method A: Using the Dashboard

1. Open http://localhost:5000
2. Click "Demo Mode" card
3. Check console for: `[HyperWatch] Switching to demo mode`
4. Click "Manual Mode" card
5. Check console for: `[HyperWatch] Switching to manual mode`
6. Manual form should appear

### Method B: Using Test Page

1. Open: http://localhost:5000/test-mode-switch.html
2. Click each mode card
3. Check log below the cards
4. Each click should show "SUCCESS" entries

### Method C: Using Console

1. Open dashboard
2. Press `F12`
3. In Console, type:
```javascript
selectMode('demo')
```
4. Press Enter
5. Demo mode should activate

Then try:
```javascript
selectMode('manual')
```
Manual form should appear.

---

## 🧪 Test 3: Verify API Endpoints

Open browser console (F12) and run:

### Test Health Endpoint:
```javascript
fetch('/health').then(r => r.json()).then(d => console.log('Health:', d))
```

**Expected Output:**
```json
{
  "status": "healthy",
  "ml_models": 5,
  "lstm_loaded": true
}
```

### Test Simulate Endpoint:
```javascript
fetch('/simulate').then(r => r.json()).then(d => console.log('Simulate:', d))
```

**Expected Output:**
```json
{
  "status": "success",
  "prediction": {
    "stage": "Normal" or "Pre-Hypertension" or "Hypertension",
    "confidence": 0.XX
  }
}
```

### If endpoints return errors:

**Problem:** Flask server not running or models not loaded

**Solutions:**
1. Check Flask server console for errors
2. Verify models exist in `E:\4th year project\hypertension_detection\models\`
3. Restart Flask server

---

## 🧪 Test 4: Check Event Listeners

Open console (F12) and run:

```javascript
// Check if selectMode is available
console.log('selectMode exists:', typeof window.selectMode !== 'undefined');

// Check mode cards exist
console.log('Mode cards:', document.querySelectorAll('.mode-card').length);

// Manually trigger click
document.getElementById('mode-demo').click();
```

**Expected:**
- `selectMode exists: true`
- `Mode cards: 3`
- Mode switching should occur

---

## 🐛 Common Issues & Solutions

### Issue 1: "selectMode is not defined"

**Cause:** JavaScript file not loaded

**Fix:**
```html
<!-- Add this BEFORE closing </body> tag in index.html -->
<script>
if (typeof window.selectMode === 'undefined') {
    console.log('[FIX] Defining selectMode');
    window.selectMode = function(mode) {
        console.log('Switching to', mode);
        document.querySelectorAll('.mode-card').forEach(c => c.classList.remove('active'));
        document.getElementById('mode-' + mode)?.classList.add('active');
    };
}
</script>
```

### Issue 2: Mode cards don't highlight

**Cause:** CSS not loaded or wrong class names

**Fix:**
1. Check `style.css` is loaded (F12 → Network)
2. Verify `.mode-card.active` CSS exists
3. Add inline styles as fallback:

```html
<style>
.mode-card { cursor: pointer; transition: all 0.3s; }
.mode-card.active { border: 2px solid #4ecca3; }
</style>
```

### Issue 3: Demo mode doesn't update vitals

**Cause:** `/simulate` endpoint not working

**Fix:**
1. Check server console for model loading errors
2. Verify models exist
3. Run diagnostic:
```bash
cd "E:\4th year project\hypertension_detection\api"
python -c "import joblib; print(joblib.load('../models/ml_random_forest_3class.pkl'))"
```

### Issue 4: Console shows errors but dashboard works

**Cause:** Old cached JavaScript conflicting with new code

**Fix:**
1. Clear browser cache completely
2. Use incognito/private mode
3. Add version parameter to script URL:
```html
<script src="{{ url_for('static', filename='js/dashboard-v2.js') }}?v=2.1"></script>
```

---

## 🔍 Debug Checklist

Run through this checklist systematically:

```
□ Flask server running (check console)
□ No model loading errors
□ Browser opened to http://localhost:5000
□ F12 console shows [HyperWatch] messages
□ No JavaScript errors in console
□ Mode cards visible on page
□ Clicking mode cards shows console logs
□ Vitals update in Demo mode
□ Manual form appears in Manual mode
□ History table populates
□ Chart renders
```

**If any box is unchecked**, stop and fix that issue before proceeding.

---

## 📊 Expected Console Output (Normal Operation)

```
[HyperWatch v2.0] Loading...
[HyperWatch v2.0] Initializing...
[HyperWatch] Switching to demo mode
[Demo] Starting...
[Demo] #1: Normal
[HyperWatch] New: Normal conf: 0.85
[Demo] #2: Pre-Hypertension
[HyperWatch] New: Pre-Hypertension conf: 0.72
[Demo] #3: Hypertension
[HyperWatch] New: Hypertension conf: 0.91
```

**If you see this**, everything is working correctly!

---

## 🚀 Nuclear Option: Complete Reset

If nothing works, do a complete reset:

### Step 1: Stop Flask Server
```
Ctrl + C in server console
```

### Step 2: Clear All Caches
```
1. Browser: Ctrl + Shift + Delete (clear everything)
2. Flask: Delete __pycache__ folders
3. System: Restart computer
```

### Step 3: Verify Files Exist
```
E:\4th year project\hypertension_detection\
├── api\app.py ✅
├── static\js\dashboard-v2.js ✅
├── static\css\style.css ✅
└── templates\index.html ✅
```

### Step 4: Start Fresh
```bash
cd "E:\4th year project\hypertension_detection\api"
python app.py
```

### Step 5: Test in Incognito Mode
```
Chrome: Ctrl + Shift + N
Firefox: Ctrl + Shift + P
Edge: Ctrl + Shift + N
```
Then open http://localhost:5000

---

## 📞 Still Not Working?

### Run This Diagnostic Script

Open browser console (F12) and paste:

```javascript
(function diagnose() {
    console.log('=== HYPERWATCH DIAGNOSTIC ===');
    console.log('1. selectMode exists:', typeof window.selectMode);
    console.log('2. Mode cards:', document.querySelectorAll('.mode-card').length);
    console.log('3. Current mode card active:', document.querySelector('.mode-card.active')?.id);
    console.log('4. Toast element:', document.getElementById('toast') ? 'exists' : 'MISSING');
    console.log('5. Manual panel:', document.getElementById('manual-panel') ? 'exists' : 'MISSING');
    
    fetch('/health')
        .then(r => r.json())
        .then(d => console.log('6. Server health:', d.status))
        .catch(e => console.log('6. Server health: ERROR -', e.message));
    
    console.log('=== END DIAGNOSTIC ===');
})();
```

**Post the output** for further assistance.

---

## ✅ Success Indicators

Dashboard is working when you see:

1. ✅ Console shows `[HyperWatch v2.0]` messages
2. ✅ Clicking mode cards switches active state
3. ✅ Demo mode updates vitals every 3 seconds
4. ✅ Predictions vary (Normal/Pre/Hypertension)
5. ✅ Manual form appears and submits
6. ✅ History table populates
7. ✅ No JavaScript errors in console
8. ✅ Toast notifications appear on mode switch

---

**Last Updated:** March 31, 2026  
**Version:** 2.0
