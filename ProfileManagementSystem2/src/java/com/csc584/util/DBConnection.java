package com.csc584.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String DRIVER   = "org.apache.derby.jdbc.ClientDriver";
    private static final String URL      = "jdbc:derby://localhost:1527/StudentProfilesDB";
    private static final String USER     = "app";
    private static final String PASSWORD = "app";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName(DRIVER);
        } catch (ClassNotFoundException e) {
            throw new SQLException("JDBC driver not found: " + DRIVER, e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}