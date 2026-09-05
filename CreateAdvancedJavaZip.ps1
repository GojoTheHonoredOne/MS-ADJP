# ============================================================
# M.Sc DCS8211 - Advanced Java Programming
# COMPLETE PROJECT GENERATOR
#
# Creates:
#   - All Java programs
#   - Package program
#   - CompileAll.bat
#   - RunProgram.bat
#   - SET_JAVA_HOME.bat
#   - JDBC SQL file
#   - README
#   - Final ZIP file
#
# IMPORTANT:
# Java files are written as UTF-8 WITHOUT BOM.
# Java compiler/runtime are configured to use the same JDK.
# ============================================================

$ErrorActionPreference = "Stop"

# ------------------------------------------------------------
# PROJECT SETTINGS
# ------------------------------------------------------------

$ProjectName = "AdvancedJava_DCS8211"
$BasePath = Join-Path $PSScriptRoot $ProjectName
$ZipPath = Join-Path $PSScriptRoot "$ProjectName.zip"

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "     M.Sc DCS8211 - Advanced Java Programming" -ForegroundColor Cyan
Write-Host "              COMPLETE PROJECT BUILDER" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

# ------------------------------------------------------------
# REMOVE OLD PROJECT
# ------------------------------------------------------------

Write-Host "Removing old project files..." -ForegroundColor Yellow

if (Test-Path $BasePath) {
    Remove-Item $BasePath -Recurse -Force
}

if (Test-Path $ZipPath) {
    Remove-Item $ZipPath -Force
}

# ------------------------------------------------------------
# CREATE PROJECT DIRECTORIES
# ------------------------------------------------------------

New-Item -ItemType Directory -Path $BasePath -Force | Out-Null
New-Item -ItemType Directory -Path "$BasePath\mypack" -Force | Out-Null

# ------------------------------------------------------------
# FUNCTION: WRITE UTF-8 WITHOUT BOM
# ------------------------------------------------------------

function Write-NoBomFile {
    param (
        [Parameter(Mandatory=$true)]
        [string]$Path,

        [Parameter(Mandatory=$true)]
        [string]$Content
    )

    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)

    [System.IO.File]::WriteAllText(
        $Path,
        $Content,
        $utf8NoBom
    )
}

# ------------------------------------------------------------
# DETECT JAVA INSTALLATIONS
# ------------------------------------------------------------

Write-Host "Searching for Java installations..." -ForegroundColor Yellow
Write-Host ""

$JavaCandidates = @()

# JAVA_HOME
if ($env:JAVA_HOME) {
    $javac = Join-Path $env:JAVA_HOME "bin\javac.exe"
    $java = Join-Path $env:JAVA_HOME "bin\java.exe"

    if ((Test-Path $javac) -and (Test-Path $java)) {
        $JavaCandidates += [PSCustomObject]@{
            Path = $env:JAVA_HOME
            Java = $java
            Javac = $javac
            Source = "JAVA_HOME"
        }
    }
}

# Common Windows JDK locations
$CommonJavaRoots = @(
    "$env:ProgramFiles\Java",
    "${env:ProgramFiles(x86)}\Java",
    "$env:ProgramFiles\Eclipse Adoptium",
    "$env:ProgramFiles\Microsoft",
    "$env:ProgramFiles\Amazon Corretto",
    "$env:ProgramFiles\BellSoft",
    "$env:ProgramFiles\Zulu"
)

foreach ($root in $CommonJavaRoots) {

    if (Test-Path $root) {

        Get-ChildItem -Path $root -Directory -ErrorAction SilentlyContinue |
        ForEach-Object {

            $candidate = $_.FullName
            $javac = Join-Path $candidate "bin\javac.exe"
            $java = Join-Path $candidate "bin\java.exe"

            if ((Test-Path $javac) -and (Test-Path $java)) {

                $alreadyExists = $false

                foreach ($item in $JavaCandidates) {
                    if ($item.Path -eq $candidate) {
                        $alreadyExists = $true
                    }
                }

                if (-not $alreadyExists) {
                    $JavaCandidates += [PSCustomObject]@{
                        Path = $candidate
                        Java = $java
                        Javac = $javac
                        Source = "Installed JDK"
                    }
                }
            }
        }
    }
}

# Also inspect PATH
$PathJavaCompiler = Get-Command javac.exe -ErrorAction SilentlyContinue

if ($PathJavaCompiler) {

    $javacPath = $PathJavaCompiler.Source
    $javaPath = Join-Path (Split-Path $javacPath) "java.exe"

    if (Test-Path $javaPath) {

        $binPath = Split-Path $javacPath
        $jdkPath = Split-Path $binPath

        $alreadyExists = $false

        foreach ($item in $JavaCandidates) {
            if ($item.Path -eq $jdkPath) {
                $alreadyExists = $true
            }
        }

        if (-not $alreadyExists) {
            $JavaCandidates += [PSCustomObject]@{
                Path = $jdkPath
                Java = $javaPath
                Javac = $javacPath
                Source = "PATH"
            }
        }
    }
}

# ------------------------------------------------------------
# GET JAVA VERSION
# ------------------------------------------------------------

$JavaInfo = @()

foreach ($candidate in $JavaCandidates) {

    try {

        $versionOutput = & $candidate.Java -version 2>&1 |
            Select-Object -First 1

        $versionText = [string]$versionOutput

        $major = 0

        if ($versionText -match '"(\d+)') {
            $major = [int]$Matches[1]
        }

        $JavaInfo += [PSCustomObject]@{
            Path = $candidate.Path
            Java = $candidate.Java
            Javac = $candidate.Javac
            Version = $versionText
            Major = $major
            Source = $candidate.Source
        }

    }
    catch {
        # Ignore invalid installations
    }
}

# ------------------------------------------------------------
# SELECT BEST JDK
# ------------------------------------------------------------

$SelectedJDK = $null

if ($JavaInfo.Count -gt 0) {

    # Prefer JDK 17 or newer.
    # Sort by version, highest first.
    $SelectedJDK = $JavaInfo |
        Where-Object { $_.Major -ge 17 } |
        Sort-Object Major -Descending |
        Select-Object -First 1

    # If no modern JDK exists, use highest available.
    if (-not $SelectedJDK) {
        $SelectedJDK = $JavaInfo |
            Sort-Object Major -Descending |
            Select-Object -First 1
    }
}

# ------------------------------------------------------------
# JAVA STATUS
# ------------------------------------------------------------

if ($SelectedJDK) {

    Write-Host "Selected JDK:" -ForegroundColor Green
    Write-Host $SelectedJDK.Path -ForegroundColor White
    Write-Host ""

    Write-Host "Java version:" -ForegroundColor Green
    Write-Host $SelectedJDK.Version
    Write-Host ""

    $SelectedJavaHome = $SelectedJDK.Path

}
else {

    Write-Host "WARNING: No complete JDK installation was found." -ForegroundColor Red
    Write-Host ""
    Write-Host "The project will still be created." -ForegroundColor Yellow
    Write-Host "Install a JDK and run SET_JAVA_HOME.bat before compiling."
    Write-Host ""

    $SelectedJavaHome = ""
}

# ============================================================
# EXPERIMENT 1
# BASIC ARITHMETIC CALCULATOR
# ============================================================

Write-NoBomFile "$BasePath\Calculator.java" @'
import java.util.Scanner;

public class Calculator {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter first number: ");
        double a = sc.nextDouble();

        System.out.print("Enter second number: ");
        double b = sc.nextDouble();

        System.out.println("Addition = " + (a + b));
        System.out.println("Subtraction = " + (a - b));
        System.out.println("Multiplication = " + (a * b));

        if (b != 0)
            System.out.println("Division = " + (a / b));
        else
            System.out.println("Cannot divide by zero");

        sc.close();
    }
}
'@

# ============================================================
# EXPERIMENT 2
# STUDENT MARK AND GRADE
# ============================================================

Write-NoBomFile "$BasePath\StudentGrade.java" @'
import java.util.Scanner;

public class StudentGrade {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int total = 0;

        System.out.print("Enter student name: ");
        String name = sc.nextLine();

        for (int i = 1; i <= 5; i++) {

            System.out.print("Enter mark " + i + ": ");
            total += sc.nextInt();
        }

        double average = total / 5.0;

        char grade;

        if (average >= 90)
            grade = 'A';
        else if (average >= 80)
            grade = 'B';
        else if (average >= 70)
            grade = 'C';
        else if (average >= 60)
            grade = 'D';
        else
            grade = 'F';

        System.out.println();
        System.out.println("Student Name: " + name);
        System.out.println("Total: " + total);
        System.out.println("Average: " + average);
        System.out.println("Grade: " + grade);

        sc.close();
    }
}
'@

# ============================================================
# EXPERIMENT 3
# MENU DRIVEN CALCULATOR
# ============================================================

Write-NoBomFile "$BasePath\MenuCalculator.java" @'
import java.util.Scanner;

public class MenuCalculator {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter first number: ");
        double a = sc.nextDouble();

        System.out.print("Enter second number: ");
        double b = sc.nextDouble();

        System.out.println();
        System.out.println("1. Addition");
        System.out.println("2. Subtraction");
        System.out.println("3. Multiplication");
        System.out.println("4. Division");

        System.out.print("Enter your choice: ");
        int choice = sc.nextInt();

        switch (choice) {

            case 1:
                System.out.println("Result = " + (a + b));
                break;

            case 2:
                System.out.println("Result = " + (a - b));
                break;

            case 3:
                System.out.println("Result = " + (a * b));
                break;

            case 4:
                if (b != 0)
                    System.out.println("Result = " + (a / b));
                else
                    System.out.println("Cannot divide by zero");
                break;

            default:
                System.out.println("Invalid choice");
        }

        sc.close();
    }
}
'@

# ============================================================
# EXPERIMENT 4
# PRIME NUMBERS IN RANGE
# ============================================================

Write-NoBomFile "$BasePath\PrimeRange.java" @'
import java.util.Scanner;

public class PrimeRange {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter lower limit: ");
        int start = sc.nextInt();

        System.out.print("Enter upper limit: ");
        int end = sc.nextInt();

        System.out.println("Prime numbers:");

        for (int n = start; n <= end; n++) {

            if (n < 2)
                continue;

            boolean prime = true;

            for (int i = 2; i <= n / i; i++) {

                if (n % i == 0) {
                    prime = false;
                    break;
                }
            }

            if (prime)
                System.out.print(n + " ");
        }

        System.out.println();

        sc.close();
    }
}
'@

# ============================================================
# EXPERIMENT 5
# PALINDROME AND ARMSTRONG
# ============================================================

Write-NoBomFile "$BasePath\NumberCheck.java" @'
import java.util.Scanner;

public class NumberCheck {

    static boolean isPalindrome(int n) {

        int original = n;
        int reverse = 0;

        while (n > 0) {

            int digit = n % 10;

            reverse = reverse * 10 + digit;

            n /= 10;
        }

        return original == reverse;
    }

    static boolean isArmstrong(int n) {

        int original = n;
        int sum = 0;

        int digits = String.valueOf(n).length();

        while (n > 0) {

            int digit = n % 10;

            sum += (int) Math.pow(digit, digits);

            n /= 10;
        }

        return original == sum;
    }

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter a number: ");
        int n = sc.nextInt();

        System.out.println("Palindrome: " +
                isPalindrome(n));

        System.out.println("Armstrong: " +
                isArmstrong(n));

        sc.close();
    }
}
'@

# ============================================================
# EXPERIMENT 6
# FIBONACCI AND FACTORIAL
# ============================================================

Write-NoBomFile "$BasePath\FibonacciFactorial.java" @'
import java.util.Scanner;

public class FibonacciFactorial {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter n: ");
        int n = sc.nextInt();

        int a = 0;
        int b = 1;

        System.out.println("Fibonacci Series:");

        for (int i = 1; i <= n; i++) {

            System.out.print(a + " ");

            int c = a + b;

            a = b;
            b = c;
        }

        long factorial = 1;

        for (int i = 1; i <= n; i++) {
            factorial *= i;
        }

        System.out.println();
        System.out.println("Factorial = " + factorial);

        sc.close();
    }
}
'@

# ============================================================
# EXPERIMENT 7
# ARRAY OPERATIONS
# ============================================================

Write-NoBomFile "$BasePath\ArrayOperations.java" @'
import java.util.Arrays;
import java.util.Scanner;

public class ArrayOperations {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter number of elements: ");
        int n = sc.nextInt();

        if (n <= 0) {
            System.out.println("Number of elements must be greater than zero.");
            sc.close();
            return;
        }

        int[] a = new int[n];

        for (int i = 0; i < n; i++) {

            System.out.print("Enter element " +
                    (i + 1) + ": ");

            a[i] = sc.nextInt();
        }

        int sum = 0;

        int largest = a[0];
        int smallest = a[0];

        for (int x : a) {

            sum += x;

            if (x > largest)
                largest = x;

            if (x < smallest)
                smallest = x;
        }

        System.out.println("Array: " +
                Arrays.toString(a));

        System.out.println("Sum = " + sum);

        System.out.println("Average = " +
                (sum / (double) n));

        System.out.println("Largest = " +
                largest);

        System.out.println("Smallest = " +
                smallest);

        Arrays.sort(a);

        System.out.println("Sorted Array = " +
                Arrays.toString(a));

        sc.close();
    }
}
'@

# ============================================================
# EXPERIMENT 8
# MATRIX OPERATIONS
# ============================================================

Write-NoBomFile "$BasePath\MatrixOperations.java" @'
import java.util.Scanner;

public class MatrixOperations {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        int[][] a = new int[2][2];
        int[][] b = new int[2][2];

        int[][] sum = new int[2][2];
        int[][] product = new int[2][2];

        System.out.println("Enter Matrix A:");

        for (int i = 0; i < 2; i++) {

            for (int j = 0; j < 2; j++) {

                a[i][j] = sc.nextInt();
            }
        }

        System.out.println("Enter Matrix B:");

        for (int i = 0; i < 2; i++) {

            for (int j = 0; j < 2; j++) {

                b[i][j] = sc.nextInt();
            }
        }

        for (int i = 0; i < 2; i++) {

            for (int j = 0; j < 2; j++) {

                sum[i][j] =
                        a[i][j] + b[i][j];

                for (int k = 0; k < 2; k++) {

                    product[i][j] +=
                            a[i][k] * b[k][j];
                }
            }
        }

        System.out.println("Matrix Addition:");

        for (int[] row : sum) {

            for (int x : row) {
                System.out.print(x + " ");
            }

            System.out.println();
        }

        System.out.println("Matrix Multiplication:");

        for (int[] row : product) {

            for (int x : row) {
                System.out.print(x + " ");
            }

            System.out.println();
        }

        sc.close();
    }
}
'@

# ============================================================
# EXPERIMENT 9
# STRING OPERATIONS
# ============================================================

Write-NoBomFile "$BasePath\StringOperations.java" @'
import java.util.Scanner;

public class StringOperations {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        System.out.print("Enter a string: ");

        String str = sc.nextLine();

        System.out.println("Length = " +
                str.length());

        System.out.println("Uppercase = " +
                str.toUpperCase());

        System.out.println("Lowercase = " +
                str.toLowerCase());

        if (str.length() > 0) {

            System.out.println(
                    "First character = " +
                    str.charAt(0));
        }

        System.out.println(
                "Reversed string = " +
                new StringBuilder(str).reverse());

        sc.close();
    }
}
'@

# ============================================================
# EXPERIMENT 10
# METHOD OVERLOADING
# ============================================================

Write-NoBomFile "$BasePath\MethodOverloading.java" @'
public class MethodOverloading {

    int add(int a, int b) {
        return a + b;
    }

    double add(double a, double b) {
        return a + b;
    }

    int add(int a, int b, int c) {
        return a + b + c;
    }

    public static void main(String[] args) {

        MethodOverloading obj =
                new MethodOverloading();

        System.out.println(
                "Sum = " + obj.add(10, 20));

        System.out.println(
                "Sum = " + obj.add(10.5, 20.5));

        System.out.println(
                "Sum = " + obj.add(10, 20, 30));
    }
}
'@

# ============================================================
# EXPERIMENT 11
# CONSTRUCTOR OVERLOADING
# ============================================================

Write-NoBomFile "$BasePath\Student.java" @'
public class Student {

    int rollNo;
    String name;

    Student() {

        rollNo = 0;
        name = "Unknown";
    }

    Student(int rollNo, String name) {

        this.rollNo = rollNo;
        this.name = name;
    }

    void display() {

        System.out.println(
                "Roll No: " + rollNo);

        System.out.println(
                "Name: " + name);
    }

    public static void main(String[] args) {

        Student s1 = new Student();

        Student s2 =
                new Student(101, "Arun");

        s1.display();

        System.out.println();

        s2.display();
    }
}
'@

# ============================================================
# EXPERIMENT 12
# INHERITANCE AND METHOD OVERRIDING
# ============================================================

Write-NoBomFile "$BasePath\InheritanceDemo.java" @'
class Employee {

    void work() {

        System.out.println(
                "Employee is working");
    }
}

class Developer extends Employee {

    @Override
    void work() {

        System.out.println(
                "Developer is writing code");
    }
}

public class InheritanceDemo {

    public static void main(String[] args) {

        Employee e =
                new Developer();

        e.work();
    }
}
'@

# ============================================================
# EXPERIMENT 13
# ABSTRACT CLASS AND INTERFACE
# ============================================================

Write-NoBomFile "$BasePath\AbstractionDemo.java" @'
abstract class Shape {

    abstract void area();
}

interface Printable {

    void print();
}

class Circle extends Shape
        implements Printable {

    double radius = 5;

    public void area() {

        System.out.println(
                "Area = " +
                Math.PI * radius * radius);
    }

    public void print() {

        System.out.println(
                "Circle object");
    }
}

public class AbstractionDemo {

    public static void main(String[] args) {

        Circle c = new Circle();

        c.area();

        c.print();
    }
}
'@

# ============================================================
# EXPERIMENT 14
# PACKAGE
# ============================================================

Write-NoBomFile "$BasePath\mypack\Message.java" @'
package mypack;

public class Message {

    public void display() {

        System.out.println(
                "Welcome to Java Package");
    }
}
'@

Write-NoBomFile "$BasePath\PackageDemo.java" @'
import mypack.Message;

public class PackageDemo {

    public static void main(String[] args) {

        Message obj =
                new Message();

        obj.display();
    }
}
'@

# ============================================================
# EXPERIMENT 15
# EXCEPTION HANDLING
# ============================================================

Write-NoBomFile "$BasePath\ExceptionDemo.java" @'
import java.util.Scanner;

public class ExceptionDemo {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        try {

            System.out.print(
                    "Enter numerator: ");

            int a = sc.nextInt();

            System.out.print(
                    "Enter denominator: ");

            int b = sc.nextInt();

            System.out.println(
                    "Result = " + (a / b));
        }

        catch (ArithmeticException e) {

            System.out.println(
                    "Error: Cannot divide by zero");
        }

        finally {

            System.out.println(
                    "Program execution completed");
        }

        sc.close();
    }
}
'@

# ============================================================
# EXPERIMENT 16
# FILE HANDLING
# ============================================================

Write-NoBomFile "$BasePath\FileDemo.java" @'
import java.io.*;

public class FileDemo {

    public static void main(String[] args) {

        try {

            FileWriter writer =
                    new FileWriter("student.txt");

            writer.write("Name: Arun\n");
            writer.write("Course: MCA\n");
            writer.write(
                    "Subject: Java Programming\n");

            writer.close();

            BufferedReader reader =
                    new BufferedReader(
                            new FileReader(
                                    "student.txt"));

            String line;

            while ((line =
                    reader.readLine()) != null) {

                System.out.println(line);
            }

            reader.close();
        }

        catch (IOException e) {

            System.out.println(
                    "File error: " +
                    e.getMessage());
        }
    }
}
'@

# ============================================================
# EXPERIMENT 17
# SWING GUI
# ============================================================

Write-NoBomFile "$BasePath\StudentGUI.java" @'
import javax.swing.*;
import java.awt.*;
import java.awt.event.*;

public class StudentGUI extends JFrame
        implements ActionListener {

    JTextField nameField;
    JTextField markField;

    JButton button;

    JLabel result;

    StudentGUI() {

        setTitle(
                "Student Grade Calculator");

        setSize(400, 300);

        setLayout(
                new FlowLayout());

        add(new JLabel(
                "Student Name:"));

        nameField =
                new JTextField(20);

        add(nameField);

        add(new JLabel("Mark:"));

        markField =
                new JTextField(10);

        add(markField);

        button =
                new JButton(
                        "Calculate Grade");

        add(button);

        result =
                new JLabel();

        add(result);

        button.addActionListener(this);

        setDefaultCloseOperation(
                JFrame.EXIT_ON_CLOSE);

        setVisible(true);
    }

    public void actionPerformed(
            ActionEvent e) {

        String name =
                nameField.getText();

        int mark;

        try {

            mark =
                    Integer.parseInt(
                            markField.getText());
        }

        catch (NumberFormatException ex) {

            result.setText(
                    "Enter a valid mark");

            return;
        }

        String grade;

        if (mark >= 90)
            grade = "A";
        else if (mark >= 80)
            grade = "B";
        else if (mark >= 70)
            grade = "C";
        else if (mark >= 60)
            grade = "D";
        else
            grade = "F";

        result.setText(
                name + " - Grade: " + grade);
    }

    public static void main(String[] args) {

        new StudentGUI();
    }
}
'@

# ============================================================
# EXPERIMENT 18
# JDBC DATABASE
# ============================================================

Write-NoBomFile "$BasePath\JDBCExample.java" @'
import java.sql.*;

public class JDBCExample {

    public static void main(String[] args) {

        String url =
                "jdbc:mysql://localhost:3306/college";

        String user = "root";

        String password = "root";

        try {

            Connection con =
                    DriverManager.getConnection(
                            url,
                            user,
                            password);

            String sql =
                    "SELECT * FROM student";

            Statement stmt =
                    con.createStatement();

            ResultSet rs =
                    stmt.executeQuery(sql);

            while (rs.next()) {

                System.out.println(
                        rs.getInt("id") + " " +
                        rs.getString("name") + " " +
                        rs.getInt("marks"));
            }

            rs.close();

            stmt.close();

            con.close();
        }

        catch (SQLException e) {

            System.out.println(
                    "Database Error: " +
                    e.getMessage());
        }
    }
}
'@

# ============================================================
# DATABASE SQL FILE
# ============================================================

Write-NoBomFile "$BasePath\database.sql" @'
CREATE DATABASE college;

USE college;

CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT
);

INSERT INTO student VALUES
(101, 'Arun', 85),
(102, 'Bala', 90),
(103, 'Chitra', 88);

SELECT * FROM student;
'@

# ============================================================
# SET_JAVA_HOME.BAT
# ============================================================

$JavaHomeForBat = $SelectedJavaHome.Replace("\", "\")

Write-NoBomFile "$BasePath\SET_JAVA_HOME.bat" @"
@echo off

title DCS8211 - Java Configuration

echo.
echo ==========================================
echo       DCS8211 Java Configuration
echo ==========================================
echo.

"@

if ($SelectedJavaHome) {

    Add-Content "$BasePath\SET_JAVA_HOME.bat" @"
set "JAVA_HOME=$SelectedJavaHome"
set "PATH=%JAVA_HOME%\bin;%PATH%"

echo JAVA_HOME:
echo %JAVA_HOME%

echo.
echo Java:
java -version

echo.
echo Java Compiler:
javac -version

echo.
echo Java configuration completed.
echo.

pause
"@
}
else {

    Add-Content "$BasePath\SET_JAVA_HOME.bat" @"
echo No JDK was detected when this project was created.
echo.
echo Install a JDK and set JAVA_HOME manually.
echo Example:
echo set "JAVA_HOME=C:\Program Files\Java\jdk-21"
echo set "PATH=%%JAVA_HOME%%\bin;%%PATH%%"
echo.
pause
"@
}

# ============================================================
# COMPILEALL.BAT
# ============================================================

Write-NoBomFile "$BasePath\CompileAll.bat" @'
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
'@

# ============================================================
# RUNPROGRAM.BAT
# ============================================================

Write-NoBomFile "$BasePath\RunProgram.bat" @'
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
'@

# ============================================================
# CHECKJAVA.BAT
# ============================================================

Write-NoBomFile "$BasePath\CheckJava.bat" @'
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
'@

# ============================================================
# CLEAN.BAT
# ============================================================

Write-NoBomFile "$BasePath\Clean.bat" @'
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
'@

# ============================================================
# README.TXT
# ============================================================

$ReadmeContent = @"
M.Sc DCS8211 - Advanced Java Programming
=========================================

COMPLETE JAVA PRACTICAL PROJECT

Programs:
1.  Calculator.java
2.  StudentGrade.java
3.  MenuCalculator.java
4.  PrimeRange.java
5.  NumberCheck.java
6.  FibonacciFactorial.java
7.  ArrayOperations.java
8.  MatrixOperations.java
9.  StringOperations.java
10. MethodOverloading.java
11. Student.java
12. InheritanceDemo.java
13. AbstractionDemo.java
14. PackageDemo.java
15. ExceptionDemo.java
16. ExceptionDemo.java
17. StudentGUI.java
18. JDBCExample.java

Package:
mypack\Message.java

BAT FILES
---------

CompileAll.bat
    Compiles all standard Java programs.

RunProgram.bat
    Opens a menu to run the programs.

SET_JAVA_HOME.bat
    Configures JAVA_HOME and PATH for the detected JDK.

CheckJava.bat
    Displays java and javac versions and locations.

Clean.bat
    Removes old .class files.

IMPORTANT JAVA VERSION FIX
---------------------------

The previous error:

UnsupportedClassVersionError:
Calculator (Unsupported major.minor version 68.0)

means the .class file was created by a newer Java compiler
than the Java runtime used to execute it.

This project avoids that problem by configuring the BAT files
to use the same JDK installation for both java and javac.

ALWAYS RUN:

1. SET_JAVA_HOME.bat
2. CompileAll.bat
3. RunProgram.bat

If the Java installation is already correct, you can simply
run CompileAll.bat and then RunProgram.bat.

JDBC
----

JDBCExample.java requires:

- MySQL Server
- MySQL Connector/J

Database SQL is available in:

database.sql

Database:

CREATE DATABASE college;

USE college;

CREATE TABLE student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT
);

INSERT INTO student VALUES
(101, 'Arun', 85),
(102, 'Bala', 90),
(103, 'Chitra', 88);

JDBC connection used by the program:

URL:
jdbc:mysql://localhost:3306/college

Username:
root

Password:
root

NOTE
----

All Java source files are saved as UTF-8 WITHOUT BOM.

This prevents errors such as:

illegal character: '\ufeff'

The standard Java programs do not require external libraries.

JDBC requires the MySQL JDBC driver JAR.
"@

Write-NoBomFile "$BasePath\README.txt" $ReadmeContent

# ============================================================
# CREATE ZIP
# ============================================================

Write-Host ""
Write-Host "Creating ZIP file..." -ForegroundColor Yellow

Compress-Archive `
    -Path $BasePath `
    -DestinationPath $ZipPath `
    -Force

# ============================================================
# VERIFY JAVA FILES
# ============================================================

Write-Host ""
Write-Host "Verifying generated files..." -ForegroundColor Yellow
Write-Host ""

$JavaFiles = Get-ChildItem `
    -Path $BasePath `
    -Filter "*.java" `
    -Recurse

Write-Host "Java source files: $($JavaFiles.Count)" -ForegroundColor Green

foreach ($file in $JavaFiles) {
    Write-Host "  OK  $($file.FullName.Replace($BasePath + '\', ''))" `
        -ForegroundColor Green
}

# ============================================================
# VERIFY BAT FILES
# ============================================================

$BatFiles = Get-ChildItem `
    -Path $BasePath `
    -Filter "*.bat"

Write-Host ""
Write-Host "BAT files: $($BatFiles.Count)" -ForegroundColor Green

foreach ($file in $BatFiles) {
    Write-Host "  OK  $($file.Name)" -ForegroundColor Green
}

# ============================================================
# FINAL OUTPUT
# ============================================================

Write-Host ""
Write-Host "==================================================" `
    -ForegroundColor Green

Write-Host "          PROJECT CREATED SUCCESSFULLY" `
    -ForegroundColor Green

Write-Host "==================================================" `
    -ForegroundColor Green

Write-Host ""

Write-Host "Project folder:" -ForegroundColor Cyan
Write-Host $BasePath

Write-Host ""

Write-Host "ZIP file:" -ForegroundColor Cyan
Write-Host $ZipPath -ForegroundColor Yellow

Write-Host ""

if ($SelectedJDK) {

    Write-Host "JDK selected:" -ForegroundColor Cyan
    Write-Host $SelectedJavaHome -ForegroundColor Green

}
else {

    Write-Host "WARNING: No JDK was automatically detected." `
        -ForegroundColor Red
}

Write-Host ""

Write-Host "IMPORTANT:" -ForegroundColor Yellow
Write-Host "1. Extract the ZIP."
Write-Host "2. Open the AdvancedJava_DCS8211 folder."
Write-Host "3. Run SET_JAVA_HOME.bat."
Write-Host "4. Run CompileAll.bat."
Write-Host "5. Run RunProgram.bat."
Write-Host ""

Write-Host "The Java source files were created WITHOUT BOM." `
    -ForegroundColor Green

Write-Host ""

Read-Host "Press Enter to finish"
