
package com.pizzeria.controlador;

import com.pizzeria.facade.ProductoFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/CambiarEstadoProductoServlet")
public class CambiarEstadoProductoServlet extends HttpServlet {

    private final ProductoFacade facade = new ProductoFacade();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null || !"admin".equals(sesion.getAttribute("rol"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            int activo = Integer.parseInt(request.getParameter("activo"));

            facade.cambiarEstadoProducto(id, activo);

        } catch (NumberFormatException e) {
            // Parámetros inválidos
        }

        response.sendRedirect(request.getContextPath()
                + "/AdminProductosServlet");
    }
}
