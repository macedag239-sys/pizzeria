
package com.pizzeria.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    private static final String URL =
        "jdbc:mysql://127.0.0.1:3306/pizzeria_db";

    private static final String USER = "root";
    private static final String PASSWORD = "";

    public static Connection conectar() {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection conexion = DriverManager.getConnection(
                URL, USER, PASSWORD
            );

            System.out.println("¡CONEXION EXITOSA!");
            return conexion;

        } catch (ClassNotFoundException e) {
            System.out.println("ERROR: NO SE ENCONTRO EL DRIVER MYSQL");
            e.printStackTrace();

        } catch (SQLException e) {
            System.out.println("ERROR MYSQL: " + e.getMessage());
            e.printStackTrace();
        }

        return null;
    }
}
