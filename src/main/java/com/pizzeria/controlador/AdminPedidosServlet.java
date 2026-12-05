
package com.pizzeria.controlador;

import com.pizzeria.facade.PedidoFacade;
import com.pizzeria.modelo.Repartidor;
import com.pizzeria.modelo.RepartidorFacade;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/AdminPedidosServlet")
public class AdminPedidosServlet extends HttpServlet {

    private final PedidoFacade facade = new PedidoFacade();
    private final RepartidorFacade repartidorFacade =
            new RepartidorFacade();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null ||
                !"admin".equalsIgnoreCase(
                        (String) sesion.getAttribute("rol"))) {

            response.sendRedirect(
                    request.getContextPath() + "/vistas/login.jsp");
            return;
        }

        request.setAttribute("pedidos", facade.obtenerPedidos());

        request.setAttribute(
                "repartidores",
                repartidorFacade.listarRepartidores()
        );

        request.getRequestDispatcher(
                "/vistas/admin_pedidos.jsp"
        ).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null ||
                !"admin".equalsIgnoreCase(
                        (String) sesion.getAttribute("rol"))) {

            response.sendRedirect(
                    request.getContextPath() + "/vistas/login.jsp");
            return;
        }

        String accion = request.getParameter("accion");
        String mensaje = "error";

        if ("asignar".equals(accion)) {

            try {

                int idPedido = Integer.parseInt(
                        request.getParameter("idPedido"));

                int idRepartidor = Integer.parseInt(
                        request.getParameter("idRepartidor"));

                if (facade.asignarRepartidor(
                        idPedido, idRepartidor)) {

                    mensaje = "asignado";
                }

            } catch (NumberFormatException e) {
                mensaje = "error";
            }
        }

        response.sendRedirect(
                request.getContextPath()
                + "/AdminPedidosServlet?mensaje=" + mensaje
        );
    }
}
