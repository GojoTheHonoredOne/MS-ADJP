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