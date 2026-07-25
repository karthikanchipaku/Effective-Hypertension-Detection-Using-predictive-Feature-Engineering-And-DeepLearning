# HyperWatch AI - Quick Start Guide (FIXED)

## ✅ What Was Fixed

### 1. Mode Switching
- **Problem:** Clicking Live/Demo/Manual buttons did nothing
- **Fix:** Added proper event listeners and `selectMode()` function
- **Result:** Modes now switch correctly with visual feedback

### 2. Demo Mode - Real Random Predictions
- **Problem:** Fake data, same prediction always
- **Fix:** Updated `/simulate` endpoint to generate 3 distinct health states:
  - **Normal:** HR 60-80, low stress, SpO2 97-99
  - **Pre-Hypertension:** HR 85-105, medium stress, SpO2 95-97
  - **Hypertension:** HR 100-130, high stress, SpO2 92-95
- **Result:** Varied predictions across all 3 classes

### 3. Live Mode - Real Wearable Integration
- **Problem:** Not polling for real data
- **Fix:** Polls `/api/latest-reading` every 3 seconds
- **Result:** Shows real Mi Band data when available

### 4. Manual Mode - Real Predictions
- **Problem:** Form not submitting properly
- **Fix:** Proper POST to `/api/predict` with validation
- **Result:** Real ML predictions from user-entered vitals

---

## 🚀 How to Start

### Step 1: Start the Flask Server

```bash
cd "E:\4th year project\hypertension_detection\api"
python app.py
```

**Expected Output:**
```
======================================================================
  HYPERWATCH AI - CLEAN SERVER (ALL BUGS FIXED)
======================================================================

  Loading ML Models...
    ✅ random_forest
    ✅ xgboost
    ✅ gradient_boosting
    ✅ decision_tree
    ✅ logistic_regression

    ✅ Scaler

  Loading LSTM...
    ✅ LSTM (94.9% acc)

  ✅ Ready
======================================================================
  Local:   http://localhost:5000
  Network: http://192.168.x.x:5000
  Classes: ['Normal', 'Pre-Hypertension', 'Hypertension']
======================================================================
```

### Step 2: Open Dashboard

**From PC:** http://localhost:5000  
**From Phone:** http://YOUR_IP:5000 (must be on same WiFi)

### Step 3: Test Each Mode

#### 🎮 Demo Mode (Default)
1. Dashboard loads in Demo Mode automatically
2. Watch vitals update every 3 seconds
3. Check prediction changes between Normal/Pre/Hypertension
4. History table populates with readings
5. Chart shows 7-day risk forecast

**Expected Console Output:**
```
[HyperWatch] Initializing dashboard...
[HyperWatch] Dashboard ready
[HyperWatch] Switching to demo mode
[Demo] Starting demo mode
[Demo] #1: Normal (conf: 0.85)
[Demo] #2: Pre-Hypertension (conf: 0.72)
[Demo] #3: Normal (conf: 0.91)
```

#### 📡 Live Mode
1. Click "Live Mode" card
2. See "Waiting for Mi Band..." message
3. Push data from Mi Band 5 via:
   ```bash
   POST http://YOUR_IP:5000/api/wearable/push
   Content-Type: application/json
   
   {
     "heart_rate": 75,
     "steps": 5000,
     "spo2": 97,
     "stress": 30,
     "age": 22,
     "height": 170,
     "weight": 65
   }
   ```
4. Dashboard updates automatically every 3 seconds

**Test with curl:**
```bash
curl -X POST http://localhost:5000/api/wearable/push \
  -H "Content-Type: application/json" \
  -d "{\"heart_rate\":75,\"steps\":5000,\"spo2\":97,\"stress\":30,\"age\":22,\"height\":170,\"weight\":65}"
```

#### ⌨️ Manual Mode
1. Click "Manual Mode" card
2. Form appears with 7 fields:
   - Heart Rate (40-200 bpm)
   - SpO2 (70-100%)
   - Steps (0-50000)
   - Stress (1-100)
   - Age (1-120)
   - Height (100-250 cm)
   - Weight (20-300 kg)
3. Enter your vitals
4. Click "Analyze Now"
5. See prediction result below form
6. Click "Reset" to clear form

**Test Values:**

| Condition | Heart Rate | SpO2 | Stress | Expected Prediction |
|-----------|-----------|------|--------|---------------------|
| Healthy | 65-75 | 98-99 | 10-30 | Normal |
| Pre-HTN | 90-100 | 95-96 | 50-65 | Pre-Hypertension |
| Hypertension | 110-130 | 92-94 | 70-90 | Hypertension |

---

## 🧪 Verification Checklist

### Console Checks (F12 → Console)
```
□ No errors on page load
□ [HyperWatch] messages appear
□ Mode switching logs correctly
□ Demo predictions show varied results
□ No "undefined" errors
```

### Network Checks (F12 → Network)
```
□ Demo Mode: /simulate called every 3s
□ Live Mode: /api/latest-reading called every 3s
□ Manual Mode: /api/predict POST on submit
□ All return 200 OK
□ Response contains prediction data
```

### UI Checks
```
□ Mode cards highlight when selected
□ Status indicator blinks green in active mode
□ Vitals update without page reload
□ Prediction badge changes color:
  - Normal = Green
  - Pre-Hypertension = Yellow
  - Hypertension = Red
□ Confidence bar width changes
□ History table populates
□ Chart updates with new data
□ Toast notifications appear
```

### Prediction Variety Check
Watch 10 demo predictions:
```
□ See at least 2 different prediction classes
□ Confidence varies (not always same %)
□ Vitals change each update
□ Risk gauge moves
```

---

## 🐛 Troubleshooting

### Problem: Modes still don't switch
**Solution:**
1. Hard refresh browser (Ctrl+Shift+R)
2. Clear browser cache
3. Check console for JavaScript errors
4. Verify `dashboard-fixed.js` loaded

### Problem: All predictions are the same
**Solution:**
1. Check server console for `[🎮 Demo]` messages
2. Verify different health states logged
3. Restart Flask server
4. Check models loaded correctly

### Problem: Live Mode shows "Waiting"
**Solution:**
1. This is normal - means no data received yet
2. Push data via `/api/wearable/push` endpoint
3. Check server console for wearable data
4. Verify IP address is correct

### Problem: Manual form doesn't submit
**Solution:**
1. Check all required fields filled
2. Verify values in valid ranges
3. Check console for validation errors
4. Ensure Flask server is running

---

## 📊 Expected Prediction Distribution

After 30 demo cycles, you should see:

| Prediction Class | Expected Count | Percentage |
|-----------------|----------------|------------|
| Normal | ~15 | 50% |
| Pre-Hypertension | ~10 | 33% |
| Hypertension | ~5 | 17% |

**If all predictions are same:**
- Check server console for health_state values
- Verify random.choice() working
- Restart server

---

## 🎯 API Endpoints Reference

### GET /health
```json
{
  "status": "healthy",
  "ml_models": 5,
  "lstm_loaded": true,
  "classes": ["Normal", "Pre-Hypertension", "Hypertension"]
}
```

### GET /simulate
```json
{
  "status": "success",
  "prediction": {
    "stage": "Normal",
    "label": 0,
    "confidence": 0.85,
    "risk_level": "low",
    "input_values": {
      "heart_rate": 72,
      "spo2": 98,
      "steps": 5000,
      "stress": 25
    }
  }
}
```

### POST /api/predict
```bash
curl -X POST http://localhost:5000/api/predict \
  -H "Content-Type: application/json" \
  -d '{"heart_rate":75,"spo2":97,"steps":5000,"stress":30,"age":22,"height":170,"weight":65}'
```

### GET /api/latest-reading
```json
{
  "status": "success",
  "reading": {
    "stage": "Pre-Hypertension",
    "confidence": 0.72,
    ...
  }
}
```

### GET /history?limit=10
```json
{
  "count": 10,
  "predictions": [
    {
      "predicted_stage": "Normal",
      "hr": 72,
      "spo2": 98,
      "steps": 5000,
      "confidence": 0.85,
      "timestamp": "2026-03-31T10:30:00"
    }
  ]
}
```

---

## 📝 Files Modified

| File | Changes |
|------|---------|
| `static/js/dashboard-fixed.js` | Complete rewrite with proper mode switching |
| `api/app.py` | Enhanced `/simulate` with 3 health states |
| `templates/index.html` | Added toast container, updated script reference |
| `static/css/style.css` | Added toast, spinner, waiting state styles |

---

## ✅ Success Criteria

Dashboard is working correctly when:

1. ✅ Clicking Demo/Live/Manual switches modes
2. ✅ Demo generates varied predictions (all 3 classes)
3. ✅ Vitals update every 3 seconds without reload
4. ✅ History table populates with real data
5. ✅ Chart updates with new risk forecast
6. ✅ Manual form submits and shows prediction
7. ✅ Live mode polls for wearable data
8. ✅ No console errors
9. ✅ Toast notifications appear on actions
10. ✅ Prediction badges color-coded correctly

---

**Last Updated:** March 31, 2026  
**Status:** ✅ PRODUCTION READY
