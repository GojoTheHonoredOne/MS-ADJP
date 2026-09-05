@echo off

title Java Programming Lab - Compile All

echo.
echo ==============================================
echo       JAVA PROGRAMMING LAB
echo          COMPILE ALL PROGRAMS
echo ==============================================
echo.

cd /d "%~dp0"

REM ------------------------------------------------
REM EXPERIMENT 1
REM ------------------------------------------------

echo [1/7] Compiling Experiment 1 - Java Applet

javac SimpleApplet.java

if %ERRORLEVEL% EQU 0 (
    echo Experiment 1 compiled successfully.
) else (
    echo Experiment 1 compilation failed.
)

echo.

REM ------------------------------------------------
REM EXPERIMENT 2
REM ------------------------------------------------

echo [2/7] Compiling Experiment 2 - AWT and Swing

javac UIComponents.java

if %ERRORLEVEL% EQU 0 (
    echo Experiment 2 compiled successfully.
) else (
    echo Experiment 2 compilation failed.
)

echo.

REM ------------------------------------------------
REM EXPERIMENT 3
REM ------------------------------------------------

echo [3/7] Compiling Experiment 3 - Event Handling

javac AWTEventDemo.java

if %ERRORLEVEL% EQU 0 (
    echo Experiment 3 compiled successfully.
) else (
    echo Experiment 3 compilation failed.
)

echo.

REM ------------------------------------------------
REM EXPERIMENT 4
REM ------------------------------------------------

echo [4/7] Compiling Experiment 4 - Servlet

if exist "lib\jakarta.servlet-api.jar" (

    javac -cp "lib\jakarta.servlet-api.jar" WelcomeServlet.java

    if %ERRORLEVEL% EQU 0 (
        echo Experiment 4 compiled successfully.
    ) else (
        echo Experiment 4 compilation failed.
    )

) else (

    echo Servlet API JAR not found.
    echo Put jakarta.servlet-api.jar inside:
    echo %~dp0lib

)

echo.

REM ------------------------------------------------
REM EXPERIMENT 5
REM ------------------------------------------------

echo [5/7] Compiling Experiment 5 - JSP

echo JSP files are compiled automatically by
echo the JSP/Servlet container such as Apache Tomcat.

echo.

REM ------------------------------------------------
REM EXPERIMENT 6
REM ------------------------------------------------

echo [6/7] Compiling Experiment 6 - RMI

javac Calculator.java CalculatorImpl.java CalculatorServer.java CalculatorClient.java

if %ERRORLEVEL% EQU 0 (
    echo Experiment 6 compiled successfully.
) else (
    echo Experiment 6 compilation failed.
)

echo.

REM ------------------------------------------------
REM EXPERIMENT 7
REM ------------------------------------------------

echo [7/7] Compiling Experiment 7 - JDBC Servlet

if exist "lib\jakarta.servlet-api.jar" (

    if exist "lib\mysql-connector-j.jar" (

        javac -cp "lib\jakarta.servlet-api.jar;lib\mysql-connector-j.jar" StudentServlet.java

        if %ERRORLEVEL% EQU 0 (
            echo Experiment 7 compiled successfully.
        ) else (
            echo Experiment 7 compilation failed.
        )

    ) else (

        echo MySQL Connector/J JAR not found.
        echo Put mysql-connector-j.jar inside:
        echo %~dp0lib

    )

) else (

    echo Servlet API JAR not found.
    echo Put jakarta.servlet-api.jar inside:
    echo %~dp0lib

)

echo.

echo ==============================================
echo          COMPILATION COMPLETED
echo ==============================================
echo.

pause