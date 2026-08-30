@echo off
setlocal
cd /d "%~dp0"
where java >nul 2>nul
if errorlevel 1 (
  echo ERROR: Java is not installed or not on PATH.
  echo Install JDK 17, then run this file again.
  pause
  exit /b 1
)
if exist "gradlew.bat.real" goto build
if exist "%USERPROFILE%\.gradle\wrapper\dists" goto build
where gradle >nul 2>nul
if not errorlevel 1 goto build

echo Gradle wrapper bootstrap requires Gradle once.
echo If gradlew.bat is missing, install Gradle 8.10.2 or run this from Android Studio once.
echo.
goto build

:build
if exist gradlew.bat (
  call gradlew.bat assembleDebug
) else (
  gradle wrapper --gradle-version 8.10.2
  if errorlevel 1 exit /b 1
  call gradlew.bat assembleDebug
)
if errorlevel 1 (
  echo.
  echo BUILD FAILED.
  pause
  exit /b 1
)
echo.
echo BUILD SUCCESSFUL
echo APK: %~dp0app\build\outputs\apk\debug\app-debug.apk
pause
