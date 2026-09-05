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