package com.pizzeria.controlador;

import com.pizzeria.facade.PagoFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/HistorialPagosServlet")
public class HistorialPagosServlet extends HttpServlet {

    private final PagoFacade facade = new PagoFacade();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null
                || !"cajero".equals(sesion.getAttribute("rol"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        request.setAttribute("pagos", facade.obtenerPagos());

        request.getRequestDispatcher(
                "/vistas/historial_pagos.jsp")
                .forward(request, response);
    }
}
