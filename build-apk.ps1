$ErrorActionPreference = "Stop"

npm run build
if ($LASTEXITCODE -ne 0) { throw "Web build failed" }

npx cap sync android
if ($LASTEXITCODE -ne 0) { throw "Capacitor sync failed" }

Push-Location android
.\gradlew.bat assembleDebug
$code = $LASTEXITCODE
Pop-Location
if ($code -ne 0) { throw "Android build failed" }

Copy-Item "android\app\build\outputs\apk\debug\app-debug.apk" "$env:USERPROFILE\Desktop\momentum.apk" -Force
Write-Host "Done. momentum.apk is on your Desktop."
