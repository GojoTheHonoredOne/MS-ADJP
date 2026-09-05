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