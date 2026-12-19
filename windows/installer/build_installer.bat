@echo off
REM Builds the Windows release and the per-user installer on this machine.
REM Needs Flutter on PATH and Inno Setup 6 installed.
setlocal
cd /d "%~dp0..\.."

for /f "tokens=2 delims=: " %%v in ('findstr /b "version:" pubspec.yaml') do set VERSION=%%v
for /f "tokens=1 delims=+" %%v in ("%VERSION%") do set VERSION=%%v

call flutter build windows --release || exit /b 1
if not exist dist mkdir dist
"%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe" /DAppVersion=%VERSION% windows\installer\quvlox_share.iss || exit /b 1
echo Installer written to dist\QuvloxShare-%VERSION%-setup.exe
