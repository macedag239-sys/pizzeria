
package com.pizzeria.controlador;

import com.pizzeria.facade.ProductoFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/AdminProductosServlet")
public class AdminProductosServlet extends HttpServlet {

    private final ProductoFacade facade = new ProductoFacade();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null
                || !"admin".equals(sesion.getAttribute("rol"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        request.setAttribute("productos",
                facade.listarTodosProductos());

        request.getRequestDispatcher(
                "/vistas/admin_productos.jsp")
                .forward(request, response);
    }
}
