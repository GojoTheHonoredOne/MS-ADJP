@echo off
setlocal EnableExtensions

title DCS8211 Advanced Java - Run Programs

REM Load Java configuration
if exist "%~dp0SET_JAVA_HOME.bat" (
    call "%~dp0SET_JAVA_HOME.bat" >nul
)

:MENU

cls

echo ==========================================
echo       M.Sc DCS8211 - Advanced Java
echo ==========================================
echo.

echo Java Runtime:
java -version

echo.
echo ==========================================
echo.

echo  1. Basic Arithmetic Calculator
echo  2. Student Grade
echo  3. Menu Calculator
echo  4. Prime Numbers
echo  5. Palindrome and Armstrong
echo  6. Fibonacci and Factorial
echo  7. Array Operations
echo  8. Matrix Operations
echo  9. String Operations
echo 10. Method Overloading
echo 11. Constructor Overloading
echo 12. Inheritance and Overriding
echo 13. Abstract Class and Interface
echo 14. Package Demo
echo 15. Exception Handling
echo 16. File Handling
echo 17. Swing GUI
echo 18. JDBC Database
echo 19. Exit

echo.

set /p choice="Enter your choice: "

if "%choice%"=="1" goto P1
if "%choice%"=="2" goto P2
if "%choice%"=="3" goto P3
if "%choice%"=="4" goto P4
if "%choice%"=="5" goto P5
if "%choice%"=="6" goto P6
if "%choice%"=="7" goto P7
if "%choice%"=="8" goto P8
if "%choice%"=="9" goto P9
if "%choice%"=="10" goto P10
if "%choice%"=="11" goto P11
if "%choice%"=="12" goto P12
if "%choice%"=="13" goto P13
if "%choice%"=="14" goto P14
if "%choice%"=="15" goto P15
if "%choice%"=="16" goto P16
if "%choice%"=="17" goto P17
if "%choice%"=="18" goto P18
if "%choice%"=="19" exit /b 0

echo.
echo Invalid choice.
pause
goto MENU


:P1
java Calculator
pause
goto MENU


:P2
java StudentGrade
pause
goto MENU


:P3
java MenuCalculator
pause
goto MENU


:P4
java PrimeRange
pause
goto MENU


:P5
java NumberCheck
pause
goto MENU


:P6
java FibonacciFactorial
pause
goto MENU


:P7
java ArrayOperations
pause
goto MENU


:P8
java MatrixOperations
pause
goto MENU


:P9
java StringOperations
pause
goto MENU


:P10
java MethodOverloading
pause
goto MENU


:P11
java Student
pause
goto MENU


:P12
java InheritanceDemo
pause
goto MENU


:P13
java AbstractionDemo
pause
goto MENU


:P14
java PackageDemo
pause
goto MENU


:P15
java ExceptionDemo
pause
goto MENU


:P16
java FileDemo
pause
goto MENU


:P17
java StudentGUI
pause
goto MENU


:P18
echo.
echo JDBC program requires MySQL Connector/J.
echo Make sure the MySQL JDBC driver is available.
echo.
java JDBCExample
pause
goto MENU