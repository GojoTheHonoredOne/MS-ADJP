@echo off

title DCS8211 - Check Java Installation

echo.
echo ==========================================
echo          JAVA INSTALLATION CHECK
echo ==========================================
echo.

echo java -version:
echo.
java -version

echo.
echo javac -version:
echo.
javac -version

echo.
echo Location of java:
where java

echo.
echo Location of javac:
where javac

echo.
echo JAVA_HOME:
echo %JAVA_HOME%

echo.
echo ==========================================
echo.

pause