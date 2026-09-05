```powershell
# ============================================================
# JAVA PROGRAMMING LAB - FILE CREATION SCRIPT
# ============================================================
# This script creates all source files for Experiments 1-7.
#
# STRUCTURE:
# JavaProgrammingLab\
#     All Java, HTML, JSP and SQL files
#     lib\
#         Required external JAR files
#
# No separate folder is created for each experiment.
#
# IMPORTANT:
# Files are written as UTF-8 WITHOUT BOM.
# This prevents:
#     error: illegal character: '\ufeff'
# ============================================================

$root = "JavaProgrammingLab"

Write-Host ""
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "       JAVA PROGRAMMING LAB SETUP" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host ""

# ============================================================
# FUNCTION TO CREATE FILE WITHOUT UTF-8 BOM
# ============================================================

function Write-SourceFile {
    param (
        [string]$Path,
        [string]$Content
    )

    # UTF-8 encoding WITHOUT BOM
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)

    [System.IO.File]::WriteAllText(
        $Path,
        $Content,
        $utf8NoBom
    )

    Write-Host "Created: $Path" -ForegroundColor Green
}

# ============================================================
# CREATE ONLY MAIN PROJECT DIRECTORY AND LIB DIRECTORY
# ============================================================

$directories = @(
    "$root",
    "$root\lib"
)

foreach ($directory in $directories) {
    New-Item -ItemType Directory -Path $directory -Force | Out-Null
}

# ============================================================
# EXPERIMENT 1
# JAVA APPLET
# ============================================================

Write-SourceFile "$root\SimpleApplet.java" @'
import java.applet.Applet;
import java.awt.*;

public class SimpleApplet extends Applet {

    Label title;
    Button button;

    public void init() {

        setLayout(new FlowLayout());

        title = new Label("Welcome to Java Applet");
        button = new Button("Click Me");

        add(title);
        add(button);

        setBackground(Color.LIGHT_GRAY);
        setForeground(Color.BLACK);
    }
}
'@

Write-SourceFile "$root\applet_index.html" @'
<!DOCTYPE html>
<html>

<head>
    <title>Java Applet Demo</title>
</head>

<body>

<h2>Java Applet</h2>

<applet code="SimpleApplet.class"
        width="400"
        height="200">
</applet>

</body>
</html>
'@

# ============================================================
# EXPERIMENT 2
# AWT AND SWING COMPONENTS
# ============================================================

Write-SourceFile "$root\UIComponents.java" @'
import javax.swing.*;
import java.awt.*;

public class UIComponents extends JFrame {

    UIComponents() {

        setTitle("AWT and Swing Components");
        setSize(600, 450);
        setLayout(new FlowLayout());

        JLabel nameLabel =
            new JLabel("Name:");

        JTextField nameField =
            new JTextField(15);

        JButton submitButton =
            new JButton("Submit");

        JCheckBox javaBox =
            new JCheckBox("Java");

        JCheckBox pythonBox =
            new JCheckBox("Python");

        String[] courses = {
            "Java",
            "Python",
            "C",
            "C++",
            "HTML"
        };

        JList<String> courseList =
            new JList<>(courses);

        JScrollBar scrollBar =
            new JScrollBar(
                JScrollBar.HORIZONTAL,
                30,
                20,
                0,
                100
            );

        JMenuBar menuBar =
            new JMenuBar();

        JMenu fileMenu =
            new JMenu("File");

        JMenuItem openItem =
            new JMenuItem("Open");

        JMenuItem exitItem =
            new JMenuItem("Exit");

        fileMenu.add(openItem);
        fileMenu.add(exitItem);

        menuBar.add(fileMenu);

        setJMenuBar(menuBar);

        add(nameLabel);
        add(nameField);
        add(submitButton);
        add(javaBox);
        add(pythonBox);

        add(new JLabel("Select Course:"));

        add(new JScrollPane(courseList));

        add(scrollBar);

        setDefaultCloseOperation(
            JFrame.EXIT_ON_CLOSE
        );

        setVisible(true);
    }

    public static void main(String[] args) {

        new UIComponents();
    }
}
'@

# ============================================================
# EXPERIMENT 3
# AWT EVENT HANDLING
# ============================================================

Write-SourceFile "$root\AWTEventDemo.java" @'
import java.awt.*;
import java.awt.event.*;

public class AWTEventDemo
        extends Frame
        implements ActionListener {

    TextField textField;
    Button helloButton;
    Button clearButton;

    AWTEventDemo() {

        setTitle("AWT Event Handling");
        setSize(400, 200);
        setLayout(new FlowLayout());

        textField =
            new TextField(20);

        helloButton =
            new Button("Hello");

        clearButton =
            new Button("Clear");

        helloButton.addActionListener(this);
        clearButton.addActionListener(this);

        add(textField);
        add(helloButton);
        add(clearButton);

        addWindowListener(
            new WindowAdapter() {

                public void windowClosing(
                    WindowEvent e) {

                    dispose();
                }
            }
        );

        setVisible(true);
    }

    public void actionPerformed(
        ActionEvent e) {

        if (e.getSource() == helloButton) {

            textField.setText(
                "Hello! Welcome to Java"
            );
        }

        if (e.getSource() == clearButton) {

            textField.setText("");
        }
    }

    public static void main(String[] args) {

        new AWTEventDemo();
    }
}
'@

# ============================================================
# EXPERIMENT 4
# SERVLET
# ============================================================

Write-SourceFile "$root\WelcomeServlet.java" @'
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class WelcomeServlet
        extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType(
            "text/html"
        );

        PrintWriter out =
            response.getWriter();

        String name =
            request.getParameter("name");

        out.println("<html>");
        out.println("<body>");

        out.println(
            "<h1>Welcome " +
            name +
            "</h1>"
        );

        out.println(
            "<p>This response is generated by a Servlet.</p>"
        );

        out.println("</body>");
        out.println("</html>");
    }
}
'@

Write-SourceFile "$root\servlet_index.html" @'
<!DOCTYPE html>
<html>

<head>
    <title>Servlet Demo</title>
</head>

<body>

<h2>Servlet Application</h2>

<form action="welcome" method="get">

    Enter Name:

    <input type="text" name="name">

    <input type="submit" value="Submit">

</form>

</body>
</html>
'@

Write-SourceFile "$root\web.xml" @'
<?xml version="1.0" encoding="UTF-8"?>

<web-app
    xmlns="https://jakarta.ee/xml/ns/jakartaee"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="
        https://jakarta.ee/xml/ns/jakartaee
        https://jakarta.ee/xml/ns/jakartaee/web-app_6_0.xsd"
    version="6.0">

    <servlet>

        <servlet-name>
            WelcomeServlet
        </servlet-name>

        <servlet-class>
            WelcomeServlet
        </servlet-class>

    </servlet>

    <servlet-mapping>

        <servlet-name>
            WelcomeServlet
        </servlet-name>

        <url-pattern>
            /welcome
        </url-pattern>

    </servlet-mapping>

</web-app>
'@

# ============================================================
# EXPERIMENT 5
# JSP
# ============================================================

Write-SourceFile "$root\student.jsp" @'
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>

<html>

<head>
    <title>JSP Application</title>
</head>

<body>

<h2>Student Registration</h2>

<form method="post">

    Enter Student Name:

    <input
        type="text"
        name="studentName">

    <input
        type="submit"
        value="Submit">

</form>

<%

    String name =
        request.getParameter("studentName");

    if (name != null &&
        !name.isEmpty()) {

%>

    <h3>
        Welcome <%= name %>!
    </h3>

    <p>
        Your registration was successful.
    </p>

<%

    }

%>

</body>

</html>
'@

# ============================================================
# EXPERIMENT 6
# RMI
# ============================================================

Write-SourceFile "$root\Calculator.java" @'
import java.rmi.*;

public interface Calculator
        extends Remote {

    int add(int a, int b)
        throws RemoteException;
}
'@

Write-SourceFile "$root\CalculatorImpl.java" @'
import java.rmi.*;
import java.rmi.server.*;

public class CalculatorImpl
        extends UnicastRemoteObject
        implements Calculator {

    public CalculatorImpl()
            throws RemoteException {

        super();
    }

    public int add(
            int a,
            int b)
            throws RemoteException {

        return a + b;
    }
}
'@

Write-SourceFile "$root\CalculatorServer.java" @'
import java.rmi.*;

public class CalculatorServer {

    public static void main(String[] args) {

        try {

            CalculatorImpl obj =
                new CalculatorImpl();

            Naming.rebind(
                "rmi://localhost/Calculator",
                obj
            );

            System.out.println(
                "Calculator Server Started"
            );

        } catch (Exception e) {

            System.out.println(e);
        }
    }
}
'@

Write-SourceFile "$root\CalculatorClient.java" @'
import java.rmi.*;

public class CalculatorClient {

    public static void main(String[] args) {

        try {

            Calculator obj =
                (Calculator) Naming.lookup(
                    "rmi://localhost/Calculator"
                );

            int result =
                obj.add(20, 30);

            System.out.println(
                "Addition = " + result
            );

        } catch (Exception e) {

            System.out.println(e);
        }
    }
}
'@

# ============================================================
# EXPERIMENT 7
# JDBC
# ============================================================

Write-SourceFile "$root\StudentServlet.java" @'
import java.io.*;
import java.sql.*;

import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class StudentServlet
        extends HttpServlet {

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType(
            "text/html"
        );

        PrintWriter out =
            response.getWriter();

        String name =
            request.getParameter("name");

        String department =
            request.getParameter("department");

        int mark =
            Integer.parseInt(
                request.getParameter("mark")
            );

        String url =
            "jdbc:mysql://localhost:3306/college";

        String user = "root";
        String password = "root";

        try {

            Class.forName(
                "com.mysql.cj.jdbc.Driver"
            );

            Connection con =
                DriverManager.getConnection(
                    url,
                    user,
                    password
                );

            String insertSQL =
                "INSERT INTO student " +
                "(name, department, mark) " +
                "VALUES (?, ?, ?)";

            PreparedStatement ps =
                con.prepareStatement(
                    insertSQL
                );

            ps.setString(1, name);
            ps.setString(2, department);
            ps.setInt(3, mark);

            ps.executeUpdate();

            out.println(
                "<h2>Student Record Saved</h2>"
            );

            String selectSQL =
                "SELECT * FROM student";

            Statement st =
                con.createStatement();

            ResultSet rs =
                st.executeQuery(
                    selectSQL
                );

            out.println(
                "<h2>Student Records</h2>"
            );

            out.println(
                "<table border='1'>"
            );

            out.println(
                "<tr>" +
                "<th>ID</th>" +
                "<th>Name</th>" +
                "<th>Department</th>" +
                "<th>Mark</th>" +
                "</tr>"
            );

            while (rs.next()) {

                out.println(
                    "<tr>" +

                    "<td>" +
                    rs.getInt("id") +
                    "</td>" +

                    "<td>" +
                    rs.getString("name") +
                    "</td>" +

                    "<td>" +
                    rs.getString("department") +
                    "</td>" +

                    "<td>" +
                    rs.getInt("mark") +
                    "</td>" +

                    "</tr>"
                );
            }

            out.println("</table>");

            rs.close();
            st.close();
            ps.close();
            con.close();

        } catch (Exception e) {

            out.println(
                "<h3>Error: " +
                e.getMessage() +
                "</h3>"
            );
        }
    }
}
'@

Write-SourceFile "$root\jdbc_index.html" @'
<!DOCTYPE html>

<html>

<head>
    <title>Student Database</title>
</head>

<body>

<h2>Student Registration</h2>

<form
    action="StudentServlet"
    method="post">

    Name:

    <input
        type="text"
        name="name">

    <br><br>

    Department:

    <input
        type="text"
        name="department">

    <br><br>

    Mark:

    <input
        type="text"
        name="mark">

    <br><br>

    <input
        type="submit"
        value="Save">

</form>

</body>

</html>
'@

# ============================================================
# DATABASE SQL
# ============================================================

Write-SourceFile "$root\database.sql" @'
CREATE DATABASE college;

USE college;

CREATE TABLE student (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    department VARCHAR(50),
    mark INT
);
'@

# ============================================================
# COMPILE ALL BAT FILE
# ============================================================

Write-SourceFile "$root\compile_all.bat" @'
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
'@

# ============================================================
# README
# ============================================================

Write-SourceFile "$root\README.txt" @'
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
'@

# ============================================================
# COMPLETION MESSAGE
# ============================================================

Write-Host ""
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "        FILE CREATION COMPLETED" -ForegroundColor Green
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Project location:" -ForegroundColor Yellow
Write-Host "$root"

Write-Host ""
Write-Host "All experiment files are in ONE folder." -ForegroundColor Green
Write-Host "Only the lib folder is created for external JAR files." -ForegroundColor Green

Write-Host ""
Write-Host "To compile all standalone programs:" -ForegroundColor Yellow
Write-Host "cd $root"
Write-Host ".\compile_all.bat"

Write-Host ""
Write-Host "UTF-8 BOM problem has been fixed." -ForegroundColor Green
Write-Host ""
```
