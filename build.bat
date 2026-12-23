@echo off
cd /d "%~dp0"
rem Builds go to C:\RavenVitalsApps (outside OneDrive, exempt from the antivirus); earlier ones to its Old Versions.
set DEST=C:\RavenVitalsApps\RavenVitals
set OLD=C:\RavenVitalsApps\Old Versions
rem Builds RavenVitals.exe on .NET 10: one exe, with LibreHardwareMonitor built in. Needs the .NET 10 SDK
rem to build, and the .NET 10 Desktop Runtime to run.
rem "build.bat package" also makes RavenVitals.zip for a release.
set OUT=%LOCALAPPDATA%\RavenVitals\Build\publish-RavenVitals
dotnet publish RavenVitals.csproj -c Release -nologo -v q -p:PublishSingleFile=true -o "%OUT%" || exit /b 1
copy /y "%OUT%\RavenVitals.exe" RavenVitals.new.exe >nul || exit /b 1
rem Keep previous binaries. Never delete recovery material during a build.
if not exist "%DEST%\" mkdir "%DEST%" || exit /b 1
if not exist "%OLD%\" mkdir "%OLD%" || exit /b 1
if exist "%DEST%\RavenVitals.exe" (
  for /f %%t in ('powershell -NoProfile -Command "[Guid]::NewGuid().ToString('N')"') do move /y "%DEST%\RavenVitals.exe" "%OLD%\RavenVitals-%%t.exe" >nul
  if exist "%DEST%\RavenVitals.exe" exit /b 1
)
move /y RavenVitals.new.exe "%DEST%\RavenVitals.exe" >nul || exit /b 1
if exist lib\ xcopy /e /i /y /q lib "%DEST%\lib" >nul
echo Built %DEST%\RavenVitals.exe
rem This fork ships unsigned builds. Add your own code-signing step here if needed.
if /i not "%~1"=="package" exit /b 0
rem Packaging reads the exe from this folder: copy it in for the zip, then take it out again.
copy /y "%DEST%\RavenVitals.exe" RavenVitals.exe >nul || exit /b 1
powershell -NoProfile -ExecutionPolicy Bypass -File package.ps1 -App RavenVitals
if errorlevel 1 (del RavenVitals.exe & exit /b 1)
del RavenVitals.exe
exit /b 0
