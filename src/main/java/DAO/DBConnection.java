package DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
   
    private static final String JDBC_URL = "jdbc:mysql://localhost:3306/dataweb";
    private static final String JDBC_USERNAME = "root";
    private static final String JDBC_PASSWORD = "2005";
  

    private static final String JDBC_DRIVER = "com.mysql.cj.jdbc.Driver";

    static {
        try {
            Class.forName(JDBC_DRIVER);
            System.out.println("MySQL JDBC Driver Registered!");
        } catch (ClassNotFoundException e) {
            System.err.println("Could not find JDBC Driver: " + JDBC_DRIVER);
            e.printStackTrace();
          
        }
    }

   
    public static Connection getConnection() {
        Connection connection = null;
        try {
            connection = DriverManager.getConnection(JDBC_URL, JDBC_USERNAME, JDBC_PASSWORD);
           
             System.out.println("Database connection established.");
        } catch (SQLException e) {
            System.err.println("Database Connection Failed! Check output console");
            e.printStackTrace();
           
        }
        return connection;
    }

   
    public static void closeConnection(Connection connection) {
        if (connection != null) {
            try {
                connection.close();
                 System.out.println("Database connection closed.");
            } catch (SQLException e) {
                System.err.println("Error closing database connection.");
                e.printStackTrace();
            }
        }
    }

    
}