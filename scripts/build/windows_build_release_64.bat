@echo off
setlocal

cd /d "%~dp0..\.."
if errorlevel 1 exit /b %errorlevel%

"%CD%\tools\lua-bin\win64\lua55.exe" ^
    "%CD%\build.lua" ^
    TARGET=BUILD ^
    BIN_TYPE=RELEASE ^
    ARCH=X86_64

exit /b %errorlevel%
