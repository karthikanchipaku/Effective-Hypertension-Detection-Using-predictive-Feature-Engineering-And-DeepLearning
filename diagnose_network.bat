@echo off
echo ========================================
echo  NETWORK DIAGNOSTIC FOR MOBILE CONNECTION
echo ========================================
echo.

echo [1] Your PC's IP Address:
ipconfig | findstr /i "IPv4"
echo.

echo [2] Testing if server responds locally:
curl -s http://localhost:5000/health >nul 2>&1
if %errorlevel%==0 (
    echo    ✅ Server responding on localhost
    curl -s http://localhost:5000/health
) else (
    echo    ❌ Server NOT responding on localhost
)
echo.

echo [3] Testing if server responds on network IP:
curl -s http://192.168.0.102:5000/health >nul 2>&1
if %errorlevel%==0 (
    echo    ✅ Server responding on 192.168.0.102
    curl -s http://192.168.0.102:5000/health
) else (
    echo    ❌ Server NOT responding on 192.168.0.102
)
echo.

echo [4] Server process check:
netstat -ano | findstr :5000 | findstr LISTENING
echo.

echo [5] Network adapter details:
ipconfig | findstr /i "IPv4 Subnet Gateway"
echo.

echo ========================================
echo  TROUBLESHOOTING STEPS:
echo ========================================
echo 1. Ensure mobile device is on SAME WiFi network
echo 2. Try pinging your PC from mobile:
echo    ping 192.168.0.102
echo 3. If ping fails - check router AP Isolation
echo 4. Try connecting via USB tethering instead
echo 5. Check if router blocks device-to-device
echo ========================================
pause
