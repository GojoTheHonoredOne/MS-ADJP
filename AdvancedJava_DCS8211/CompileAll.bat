@echo off
setlocal EnableExtensions

title DCS8211 Advanced Java - Compile All

echo.
echo ==========================================
echo     M.Sc DCS8211 - Advanced Java
echo          COMPILATION PROGRAM
echo ==========================================
echo.

REM ----------------------------------------------------------
REM If SET_JAVA_HOME.bat exists, load the JDK configuration.
REM ----------------------------------------------------------

if exist "%~dp0SET_JAVA_HOME.bat" (
    call "%~dp0SET_JAVA_HOME.bat" >nul
)

echo Checking Java...
echo.

where java >nul 2>nul

if errorlevel 1 (
    echo ERROR: java.exe was not found.
    echo.
    echo Please install a JDK.
    echo Then run SET_JAVA_HOME.bat.
    echo.
    pause
    exit /b 1
)

where javac >nul 2>nul

if errorlevel 1 (
    echo ERROR: javac.exe was not found.
    echo.
    echo A JDK is required.
    echo A Java Runtime alone is not sufficient.
    echo.
    pause
    exit /b 1
)

echo Java Runtime:
java -version

echo.
echo Java Compiler:
javac -version

echo.
echo Java location:
where java

echo.
echo Javac location:
where javac

echo.
echo ==========================================
echo          REMOVING OLD CLASS FILES
echo ==========================================
echo.

del /Q *.class >nul 2>nul
del /Q mypack\*.class >nul 2>nul

echo Old class files removed.
echo.

echo ==========================================
echo          COMPILING PROGRAMS
echo ==========================================
echo.

echo [1/18] Calculator.java
javac Calculator.java
if errorlevel 1 goto ERROR

echo [2/18] StudentGrade.java
javac StudentGrade.java
if errorlevel 1 goto ERROR

echo [3/18] MenuCalculator.java
javac MenuCalculator.java
if errorlevel 1 goto ERROR

echo [4/18] PrimeRange.java
javac PrimeRange.java
if errorlevel 1 goto ERROR

echo [5/18] NumberCheck.java
javac NumberCheck.java
if errorlevel 1 goto ERROR

echo [6/18] FibonacciFactorial.java
javac FibonacciFactorial.java
if errorlevel 1 goto ERROR

echo [7/18] ArrayOperations.java
javac ArrayOperations.java
if errorlevel 1 goto ERROR

echo [8/18] MatrixOperations.java
javac MatrixOperations.java
if errorlevel 1 goto ERROR

echo [9/18] StringOperations.java
javac StringOperations.java
if errorlevel 1 goto ERROR

echo [10/18] MethodOverloading.java
javac MethodOverloading.java
if errorlevel 1 goto ERROR

echo [11/18] Student.java
javac Student.java
if errorlevel 1 goto ERROR

echo [12/18] InheritanceDemo.java
javac InheritanceDemo.java
if errorlevel 1 goto ERROR

echo [13/18] AbstractionDemo.java
javac AbstractionDemo.java
if errorlevel 1 goto ERROR

echo [14/18] mypack\Message.java
javac mypack\Message.java
if errorlevel 1 goto ERROR

echo [15/18] PackageDemo.java
javac PackageDemo.java
if errorlevel 1 goto ERROR

echo [16/18] ExceptionDemo.java
javac ExceptionDemo.java
if errorlevel 1 goto ERROR

echo [17/18] FileDemo.java
javac FileDemo.java
if errorlevel 1 goto ERROR

echo [18/18] StudentGUI.java
javac StudentGUI.java
if errorlevel 1 goto ERROR

echo.
echo ==========================================
echo       ALL PROGRAMS COMPILED
echo          SUCCESSFULLY
echo ==========================================
echo.

echo NOTE:
echo JDBCExample.java requires MySQL Connector/J.
echo It is intentionally not included in the
echo standard compilation above.
echo.

pause
exit /b 0


:ERROR

echo.
echo ==========================================
echo          COMPILATION FAILED
echo ==========================================
echo.
echo Check the error message above.
echo.
pause
exit /b 1