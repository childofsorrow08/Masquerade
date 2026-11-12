@echo off
setlocal

cd /d "%~dp0..\.."
if errorlevel 1 exit /b %errorlevel%

ruby ^
    "%CD%\build.rb" ^
    TARGET=BUILD ^
    BIN_TYPE=RELEASE ^
    ARCH=X86

exit /b %errorlevel%
