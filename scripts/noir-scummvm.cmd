@echo off
setlocal
set "NOIR_HOME=%APPDATA%\DiscworldNoirScummVM"
if not exist "%NOIR_HOME%\saves" mkdir "%NOIR_HOME%\saves"
if not exist "%NOIR_HOME%\saves" exit /b 1
if not exist "%NOIR_HOME%\scummvm.ini" copy /Y "%~dp0defaults.ini" "%NOIR_HOME%\scummvm.ini" >nul
if not exist "%NOIR_HOME%\scummvm.ini" exit /b 1
start "" /B /D "%~dp0" "%~dp0scummvm.exe" --no-console --config="%NOIR_HOME%\scummvm.ini" --savepath="%NOIR_HOME%\saves" %*
