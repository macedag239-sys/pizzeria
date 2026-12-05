/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.pizzeria.controlador;

import com.pizzeria.util.Conexion;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;

/**
 *
 * @author Gilberto
 */
@WebServlet("/PruebaControladorServlet")
public class PruebaControladorServlet extends HttpServlet {

     @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        try (PrintWriter out = response.getWriter()) {

            try (Connection conexion = Conexion.conectar()) {

                if (conexion != null) {
                    out.println("<h1>Conexion exitosa con MySQL</h1>");
                    out.println("<p>Base de datos: pizzeria_db</p>");
                } else {
                    out.println("<h1>Error de conexion</h1>");
                }

            } catch (Exception e) {
                out.println("<h1>Error: " + e.getMessage() + "</h1>");
            }
        }
    }
}
