@echo off
setlocal
cd /d "%~dp0"
set "DEST=%USERPROFILE%\Documents\Paradox Interactive\Europa Universalis IV\mod"
if not exist "%DEST%" (
    echo [ERROR] EU4 mod folder was not found:
    echo         %DEST%
    echo Please start Europa Universalis IV once, then run this file again.
    pause
    exit /b 1
)
copy /Y "zz_colonial_overlord_takeover.mod" "%DEST%\" >nul
xcopy /E /I /Y "zz_colonial_overlord_takeover" "%DEST%\zz_colonial_overlord_takeover\" >nul
echo Done. The mod has been copied into:
echo     %DEST%
echo Open the game launcher, go to Mods, and enable "Colonial Overlord Takeover".
pause