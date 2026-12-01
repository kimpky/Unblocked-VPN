@echo off
setlocal EnableExtensions
set "SCRIPT_DIR=%~dp0"
set "DEST=%LOCALAPPDATA%\Psiphon"
set "EXE=%DEST%\psiphon3.exe"

echo === Psiphon setup ===
if not exist "%DEST%" mkdir "%DEST%" 2>nul

set "SRC="
if exist "%SCRIPT_DIR%psiphon3.exe" set "SRC=%SCRIPT_DIR%psiphon3.exe"
if not defined SRC if exist "%SCRIPT_DIR%PsiphonPack\psiphon3.exe" set "SRC=%SCRIPT_DIR%PsiphonPack\psiphon3.exe"
if defined SRC goto :havesrc

set "ZIP="
if exist "%SCRIPT_DIR%psiphon.zip" set "ZIP=%SCRIPT_DIR%psiphon.zip"
if not defined ZIP if exist "%SCRIPT_DIR%PsiphonPack\psiphon.zip" set "ZIP=%SCRIPT_DIR%PsiphonPack\psiphon.zip"
if not defined ZIP goto :nofiles

where tar >nul 2>&1
if errorlevel 1 goto :notar

echo Extracting zip...
tar -xf "%ZIP%" -C "%DEST%"
if exist "%EXE%" goto :haveexe
for /f "delims=" %%f in ('dir /s /b "%DEST%\psiphon3.exe" 2^>nul') do (
  copy /y "%%f" "%EXE%" >nul
  goto :haveexe
)
goto :notfound

:havesrc
echo Copying Psiphon...
copy /y "%SRC%" "%EXE%" >nul
if not exist "%EXE%" goto :notfound
goto :haveexe

:haveexe
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Psiphon.lnk'); $s.TargetPath=$env:EXE; $s.WorkingDirectory=$env:DEST; $s.Save()" >nul 2>&1
reg add "HKCU\Software\Psiphon3" /v SkipProxySettings /t REG_DWORD /d 1 /f >nul 2>&1
echo Launching Psiphon...
start "" "%EXE%"
goto :end

:nofiles
echo ERROR: no psiphon3.exe or psiphon.zip next to this script.
goto :end

:notar
echo ERROR: tar.exe not found (needs Windows 10 1803+).
goto :end

:notfound
echo ERROR: extracted, but psiphon3.exe was not found.
:end
endlocal
pause