JAVA PROGRAMMING LAB
====================

Experiments:
1. Create UI Applications Using Java Applets
2. UI Widgets and Components Using AWT & Swing
3. Event Handling Using AWT
4. Implement Servlet Concepts
5. Create Dynamic Web Pages Using JSP
6. Remote Method Invocation (RMI)
7. Create Web Applications Using JDBC


PROJECT STRUCTURE
-----------------

JavaProgrammingLab
|
|-- SimpleApplet.java
|-- applet_index.html
|
|-- UIComponents.java
|
|-- AWTEventDemo.java
|
|-- WelcomeServlet.java
|-- servlet_index.html
|-- web.xml
|
|-- student.jsp
|
|-- Calculator.java
|-- CalculatorImpl.java
|-- CalculatorServer.java
|-- CalculatorClient.java
|
|-- StudentServlet.java
|-- jdbc_index.html
|-- database.sql
|
|-- compile_all.bat
|-- README.txt
|
|-- lib
    |-- jakarta.servlet-api.jar
    |-- mysql-connector-j.jar


COMPILE
-------

Open Command Prompt:

cd JavaProgrammingLab

Then run:

compile_all.bat

Or double-click:

compile_all.bat


EXPERIMENT 1 - APPLET
---------------------

Compile:

javac SimpleApplet.java

Java Applets are legacy technology.

Modern Java versions do not support Applets.
A compatible legacy JDK is required for
Experiment 1.


EXPERIMENT 2 - AWT AND SWING
-----------------------------

Compile:

javac UIComponents.java

Run:

java UIComponents


EXPERIMENT 3 - EVENT HANDLING
------------------------------

Compile:

javac AWTEventDemo.java

Run:

java AWTEventDemo


EXPERIMENT 4 - SERVLET
----------------------

Servlet experiments require:

1. Apache Tomcat
2. Jakarta Servlet API

Required JAR:

jakarta.servlet-api.jar

Place the JAR inside:

JavaProgrammingLab\lib


EXPERIMENT 5 - JSP
------------------

JSP files are compiled and executed by
a JSP/Servlet container such as Apache Tomcat.

Required file:

student.jsp


EXPERIMENT 6 - RMI
------------------

Compile:

javac Calculator.java CalculatorImpl.java CalculatorServer.java CalculatorClient.java


Start RMI Registry:

rmiregistry


Open another Command Prompt:

cd JavaProgrammingLab

java CalculatorServer


Open another Command Prompt:

cd JavaProgrammingLab

java CalculatorClient


Expected output:

Addition = 50


EXPERIMENT 7 - JDBC
-------------------

Experiment 7 requires:

1. MySQL Server
2. MySQL Connector/J
3. Apache Tomcat
4. Jakarta Servlet API

Required JAR files:

jakarta.servlet-api.jar
mysql-connector-j.jar

Place both JAR files inside:

JavaProgrammingLab\lib


DATABASE
--------

Run database.sql in MySQL before executing
the JDBC application.

Default database connection:

Database: college
Username: root
Password: root

JDBC URL:

jdbc:mysql://localhost:3306/college


IMPORTANT
---------

All generated source files are saved as
UTF-8 WITHOUT BOM to avoid the javac error:

illegal character: '\ufeff'