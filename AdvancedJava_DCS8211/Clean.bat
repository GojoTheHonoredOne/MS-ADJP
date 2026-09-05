@echo off

title DCS8211 - Clean Project

echo.
echo Removing compiled CLASS files...
echo.

del /Q *.class >nul 2>nul
del /Q mypack\*.class >nul 2>nul

echo.
echo Compiled files removed.
echo.

pause