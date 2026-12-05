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

import com.pizzeria.facade.PedidoFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
/**
 *
 * @author Gilberto
 */
@WebServlet(name = "PedidosCajeroServlet", urlPatterns = {"/PedidosCajeroServlet"})
public class PedidosCajeroServlet extends HttpServlet {
@Override
    protected void doGet(HttpServletRequest request,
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

        PedidoFacade facade = new PedidoFacade();

        request.setAttribute("pedidos", facade.obtenerPedidos());

        request.getRequestDispatcher(
                "/vistas/pedidos_cajero.jsp")
                .forward(request, response);
    }
}
