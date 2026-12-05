
package com.pizzeria.controlador;

import com.pizzeria.facade.PedidoFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/DetallePedidoServlet")
public class DetallePedidoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null || sesion.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String rol = (String) sesion.getAttribute("rol");

        if (!"cajero".equalsIgnoreCase(rol)
                && !"admin".equalsIgnoreCase(rol)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            int idPedido = Integer.parseInt(
                    request.getParameter("idPedido"));

            PedidoFacade facade = new PedidoFacade();

            request.setAttribute("idPedido", idPedido);

            request.setAttribute(
                    "detalles",
                    facade.obtenerDetallePedido(idPedido)
            );

            request.getRequestDispatcher(
                    "/vistas/detalle_pedido.jsp")
                    .forward(request, response);

        } catch (NumberFormatException e) {

            if ("admin".equalsIgnoreCase(rol)) {
                response.sendRedirect(
                        request.getContextPath() + "/AdminPedidosServlet");
            } else {
                response.sendRedirect(
                        request.getContextPath() + "/PedidosCajeroServlet");
            }
        }
    }
}
