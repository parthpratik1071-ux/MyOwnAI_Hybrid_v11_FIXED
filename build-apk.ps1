$ErrorActionPreference="Stop"
Set-Location $PSScriptRoot
if (-not (Get-Command java -ErrorAction SilentlyContinue)) { throw "Java 17 is required." }
if (Test-Path ".\gradlew.bat") {
  & .\gradlew.bat assembleDebug
} elseif (Get-Command gradle -ErrorAction SilentlyContinue) {
  gradle wrapper --gradle-version 8.10.2
  & .\gradlew.bat assembleDebug
} else {
  throw "Gradle is not installed and the Gradle wrapper is missing. Install Gradle 8.10.2 once, then run this script."
}
Write-Host "`nAPK: $PSScriptRoot\app\build\outputs\apk\debug\app-debug.apk"
