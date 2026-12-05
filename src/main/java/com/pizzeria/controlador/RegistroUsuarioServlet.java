
package com.pizzeria.controlador;

import com.pizzeria.facade.UsuarioFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/RegistroUsuarioServlet")
public class RegistroUsuarioServlet extends HttpServlet {

    private final UsuarioFacade facade = new UsuarioFacade();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null
                || !"admin".equals(sesion.getAttribute("rol"))) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        request.getRequestDispatcher(
                "/vistas/registrar_usuario.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession sesion = request.getSession(false);

        if (sesion == null
                || !"admin".equals(sesion.getAttribute("rol"))) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        String nombreUsuario =
                request.getParameter("nombreUsuario");
        String contrasena =
                request.getParameter("contrasena");
        String rol = request.getParameter("rol");

        boolean registrado = facade.registrarUsuario(
                nombreUsuario, contrasena, rol);

        if (registrado) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/UsuariosServlet?registro=ok");
        } else {
            response.sendRedirect(
                    request.getContextPath()
                    + "/UsuariosServlet?registro=error");
        }
    }
}
