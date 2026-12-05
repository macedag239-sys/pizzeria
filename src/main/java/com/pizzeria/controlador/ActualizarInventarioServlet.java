
package com.pizzeria.controlador;

import com.pizzeria.facade.InventarioFacade;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;

@WebServlet("/ActualizarInventarioServlet")
public class ActualizarInventarioServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null ||
                !"admin".equalsIgnoreCase((String)sesion.getAttribute("rol"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("idInventario"));
            double cantidad = Double.parseDouble(request.getParameter("cantidad"));

            boolean resultado = new InventarioFacade()
                    .actualizarCantidad(id, cantidad);

            response.sendRedirect(request.getContextPath()
                    + "/InventarioServlet?actualizacion="
                    + (resultado ? "ok" : "error"));

        } catch (Exception e) {
            response.sendRedirect(request.getContextPath()
                    + "/InventarioServlet?actualizacion=error");
        }
    }
}
