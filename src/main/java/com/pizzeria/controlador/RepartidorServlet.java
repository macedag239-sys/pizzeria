
package com.pizzeria.controlador;

import com.pizzeria.modelo.Usuario;
import com.pizzeria.facade.PedidoFacade;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/RepartidorServlet")
public class RepartidorServlet extends HttpServlet {

    private PedidoFacade pedidoFacade;

    @Override
    public void init() {
        pedidoFacade = new PedidoFacade();
    }

    // MOSTRAR PEDIDOS ASIGNADOS
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null ||
            !"repartidor".equalsIgnoreCase(
                (String) sesion.getAttribute("rol"))) {

            response.sendRedirect(
                request.getContextPath() + "/vistas/login.jsp");
            return;
        }

        Usuario usuario = (Usuario) sesion.getAttribute("usuario");

        int idRepartidor = usuario.getIdUsuario();

        request.setAttribute("repartidor", usuario);

        request.setAttribute(
            "pedidos",
            pedidoFacade.obtenerPedidosRepartidor(idRepartidor)
        );

        request.getRequestDispatcher(
            "/vistas/repartidor.jsp"
        ).forward(request, response);
    }

    // ACTUALIZAR ESTADO DEL PEDIDO
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null ||
            !"repartidor".equalsIgnoreCase(
                (String) sesion.getAttribute("rol"))) {

            response.sendRedirect(
                request.getContextPath() + "/vistas/login.jsp");
            return;
        }

        Usuario usuario = (Usuario) sesion.getAttribute("usuario");

        try {
            int idPedido = Integer.parseInt(
                request.getParameter("idPedido"));

            String estado = request.getParameter("estado");

            boolean actualizado =
                pedidoFacade.cambiarEstadoRepartidor(
                    idPedido,
                    usuario.getIdUsuario(),
                    estado
                );

            response.sendRedirect(
                request.getContextPath()
                + "/RepartidorServlet?mensaje="
                + (actualizado ? "actualizado" : "error")
            );

        } catch (NumberFormatException e) {

            response.sendRedirect(
                request.getContextPath()
                + "/RepartidorServlet?mensaje=error"
            );
        }
    }
}
