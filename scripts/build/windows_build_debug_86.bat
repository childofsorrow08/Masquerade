@echo off
setlocal

cd /d "%~dp0..\.."
if errorlevel 1 exit /b %errorlevel%

"%CD%\tools\lua-bin\win32\lua55.exe" ^
    "%CD%\build.lua" ^
    TARGET=BUILD ^
    BIN_TYPE=DEBUG ^
    ARCH=X86

exit /b %errorlevel%
