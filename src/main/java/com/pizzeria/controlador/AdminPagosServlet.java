
package com.pizzeria.controlador;

import com.pizzeria.facade.PagoFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/AdminPagosServlet")
public class AdminPagosServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null ||
                !"admin".equalsIgnoreCase(
                        (String) sesion.getAttribute("rol"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        PagoFacade facade = new PagoFacade();

        request.setAttribute("pagos", facade.obtenerPagos());

        request.getRequestDispatcher("/vistas/admin_pagos.jsp")
                .forward(request, response);
    }
}
