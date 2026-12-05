
package com.pizzeria.controlador;

import com.pizzeria.facade.UsuarioFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/UsuariosServlet")
public class UsuariosServlet extends HttpServlet {

    private final UsuarioFacade facade = new UsuarioFacade();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null ||
                !"admin".equals(sesion.getAttribute("rol"))) {

            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        request.setAttribute("usuarios", facade.obtenerUsuarios());

        request.getRequestDispatcher(
                "/vistas/usuarios.jsp").forward(request, response);
    }
}
