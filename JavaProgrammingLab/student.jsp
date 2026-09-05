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