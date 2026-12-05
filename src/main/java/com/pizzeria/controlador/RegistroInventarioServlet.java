
package com.pizzeria.controlador;

import com.pizzeria.facade.InventarioFacade;
import com.pizzeria.modelo.Inventario;
import com.pizzeria.util.Conexion;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/RegistroInventarioServlet")
public class RegistroInventarioServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (!esAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(
                 "SELECT id_producto, nombre FROM productos WHERE activo = 1");
             ResultSet rs = ps.executeQuery()) {

            request.setAttribute("productos", rsToList(rs));

            request.getRequestDispatcher("/vistas/registrar_inventario.jsp")
                    .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private java.util.List<String[]> rsToList(ResultSet rs)
            throws SQLException {
        java.util.List<String[]> lista = new java.util.ArrayList<>();
        while (rs.next()) {
            lista.add(new String[]{
                rs.getString("id_producto"),
                rs.getString("nombre")
            });
        }
        return lista;
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (!esAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            Inventario inv = new Inventario();
            inv.setIdProducto(Integer.parseInt(request.getParameter("idProducto")));
            inv.setIngrediente(request.getParameter("ingrediente"));
            inv.setCantidad(Double.parseDouble(request.getParameter("cantidad")));
            inv.setUnidad(request.getParameter("unidad"));

            boolean resultado = new InventarioFacade().registrarIngrediente(inv);

            response.sendRedirect(request.getContextPath()
                    + "/InventarioServlet?registro=" + (resultado ? "ok" : "error"));

        } catch (Exception e) {
            response.sendRedirect(request.getContextPath()
                    + "/InventarioServlet?registro=error");
        }
    }

    private boolean esAdmin(HttpServletRequest request) {
        HttpSession sesion = request.getSession(false);
        return sesion != null
                && "admin".equalsIgnoreCase((String) sesion.getAttribute("rol"));
    }
}
