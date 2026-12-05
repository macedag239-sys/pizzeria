/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.pizzeria.controlador;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.pizzeria.facade.PedidoFacade;
import com.pizzeria.modelo.Producto;
import com.pizzeria.modelo.Usuario;
import com.pizzeria.util.Conexion;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;

/**
 *
 * @author Gilberto
 */
@WebServlet(name = "ConfirmarPedidoServlet", urlPatterns = {"/ConfirmarPedidoServlet"})
public class ConfirmarPedidoServlet extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null || sesion.getAttribute("usuario") == null
                || !"cliente".equalsIgnoreCase(
                        (String) sesion.getAttribute("rol"))) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp");
            return;
        }

        List<Producto> carrito =
                (List<Producto>) sesion.getAttribute("carrito");

        List<Integer> cantidades =
                (List<Integer>) sesion.getAttribute("cantidades");

        if (carrito == null || cantidades == null
                || carrito.isEmpty()
                || carrito.size() != cantidades.size()) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/CarritoServlet?error=vacio");
            return;
        }

        Usuario usuario = (Usuario) sesion.getAttribute("usuario");

        int idCliente = 0;

        String sql = "SELECT id_cliente FROM clientes WHERE id_usuario = ?";

        try (Connection conexion = Conexion.conectar()) {

            if (conexion == null) {
                response.sendRedirect(
                        request.getContextPath()
                        + "/CarritoServlet?error=conexion");
                return;
            }

            try (PreparedStatement ps = conexion.prepareStatement(sql)) {

                ps.setInt(1, usuario.getIdUsuario());

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        idCliente = rs.getInt("id_cliente");
                    }
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(
                    request.getContextPath()
                    + "/CarritoServlet?error=cliente");
            return;
        }

        if (idCliente <= 0) {
            response.sendRedirect(
                    request.getContextPath()
                    + "/CarritoServlet?error=cliente");
            return;
        }

        PedidoFacade facade = new PedidoFacade();

        boolean guardado = facade.confirmarPedido(
                idCliente, carrito, cantidades);

        if (guardado) {
            sesion.removeAttribute("carrito");
            sesion.removeAttribute("cantidades");

            response.sendRedirect(
                    request.getContextPath()
                    + "/vistas/cliente.jsp?pedido=exitoso");
        } else {
            response.sendRedirect(
                    request.getContextPath()
                    + "/CarritoServlet?error=guardar");
        }
    }
}
