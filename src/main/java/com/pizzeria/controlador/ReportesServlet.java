
package com.pizzeria.controlador;

import com.pizzeria.facade.ReporteFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/ReportesServlet")
public class ReportesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null ||
            !"admin".equalsIgnoreCase((String) sesion.getAttribute("rol"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        ReporteFacade facade = new ReporteFacade();

        request.setAttribute("totalVentas", facade.obtenerTotalVentas());
        request.setAttribute("totalPedidos", facade.contarPedidos());
        request.setAttribute("totalClientes", facade.contarClientes());
        request.setAttribute("estados", facade.pedidosPorEstado());
        request.setAttribute("metodos", facade.pagosPorMetodo());

        request.getRequestDispatcher("/vistas/reportes.jsp")
                .forward(request, response);
    }
}
