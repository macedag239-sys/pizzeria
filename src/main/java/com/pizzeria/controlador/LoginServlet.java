
package com.pizzeria.controlador;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.pizzeria.modelo.Usuario;
import com.pizzeria.modelo.UsuarioFacade;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    private UsuarioFacade usuarioFacade;

    @Override
    public void init() {
        usuarioFacade = new UsuarioFacade();
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String nombreUsuario = request.getParameter("usuario");
        String contrasena = request.getParameter("contrasena");

        Usuario usuario = usuarioFacade.iniciarSesion(
                nombreUsuario, contrasena
        );

        if (usuario != null) {

            HttpSession sesion = request.getSession();

            sesion.setAttribute("usuario", usuario);
            sesion.setAttribute("nombreUsuario",
                    usuario.getNombreUsuario());
            sesion.setAttribute("rol", usuario.getRol());

            String rol = usuario.getRol();

            if ("admin".equalsIgnoreCase(rol)) {

                response.sendRedirect(
                        request.getContextPath() + "/vistas/admin.jsp"
                );

            } else if ("cajero".equalsIgnoreCase(rol)) {

                response.sendRedirect(
                        request.getContextPath() + "/vistas/cajero.jsp"
                );

            } else if ("repartidor".equalsIgnoreCase(rol)) {

                response.sendRedirect(
                        request.getContextPath() + "/RepartidorServlet"
                );

            } else if ("cliente".equalsIgnoreCase(rol)) {

                response.sendRedirect(
                        request.getContextPath() + "/vistas/cliente.jsp"
                );

            } else {

                sesion.invalidate();

                response.sendRedirect(
                        request.getContextPath()
                        + "/vistas/login.jsp?error=1"
                );
            }

        } else {

            response.sendRedirect(
                    request.getContextPath()
                    + "/vistas/login.jsp?error=1"
            );
        }
    }
}
