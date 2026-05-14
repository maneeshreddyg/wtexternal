import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class TestDB {
    public static void main(String[] args) {
        String jdbcURL = "jdbc:mysql://localhost:3306/company_db?useSSL=false";
        String jdbcUsername = "root";
        String jdbcPassword = "root";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Driver loaded.");
            Connection connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
            System.out.println("Connection successful!");
            connection.close();
        } catch (SQLException e) {
            System.out.println("SQLException:");
            e.printStackTrace();
        } catch (ClassNotFoundException e) {
            System.out.println("ClassNotFoundException:");
            e.printStackTrace();
        }
    }
}
