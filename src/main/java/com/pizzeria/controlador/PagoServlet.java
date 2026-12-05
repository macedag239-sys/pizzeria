/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.pizzeria.controlador;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.pizzeria.facade.PagoFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "PagoServlet", urlPatterns = {"/PagoServlet"})
public class PagoServlet extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null || sesion.getAttribute("usuario") == null
                || !"cajero".equalsIgnoreCase(
                        (String) sesion.getAttribute("rol"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        try {

            int idPedido = Integer.parseInt(
                    request.getParameter("idPedido"));

            String metodoPago = request.getParameter("metodoPago");

            PagoFacade facade = new PagoFacade();

            boolean registrado =
                    facade.registrarPago(idPedido, metodoPago);

            response.sendRedirect(
                    request.getContextPath()
                    + "/PedidosCajeroServlet? pago="
                    + (registrado ? "ok" : "error"));

        } catch (NumberFormatException e) {

            response.sendRedirect(
                    request.getContextPath()
                    + "/PedidosCajeroServlet?pago=error");
        }
    }
}
