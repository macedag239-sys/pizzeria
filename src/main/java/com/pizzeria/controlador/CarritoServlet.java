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

import com.pizzeria.modelo.Producto;
import com.pizzeria.facade.ProductoFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author Gilberto
 */
@WebServlet(name = "CarritoServlet", urlPatterns = {"/CarritoServlet"})
public class CarritoServlet extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null || sesion.getAttribute("usuario") == null
                || !"cliente".equalsIgnoreCase(
                        (String) sesion.getAttribute("rol"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int idProducto;
        int cantidad;

        try {
            idProducto = Integer.parseInt(
                    request.getParameter("idProducto"));
            cantidad = Integer.parseInt(
                    request.getParameter("cantidad"));

            if (cantidad <= 0 || cantidad > 50) {
                response.sendRedirect(request.getContextPath()
                        + "/MenuServlet?error=cantidad");
                return;
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/MenuServlet");
            return;
        }

        ProductoFacade facade = new ProductoFacade();
        List<Producto> productos = facade.obtenerProductos();

        Producto seleccionado = null;

        for (Producto p : productos) {
            if (p.getIdProducto() == idProducto) {
                seleccionado = p;
                break;
            }
        }

        if (seleccionado == null) {
            response.sendRedirect(request.getContextPath() + "/MenuServlet");
            return;
        }

        List<Producto> carrito =
                (List<Producto>) sesion.getAttribute("carrito");

        if (carrito == null) {
            carrito = new ArrayList<>();
        }

        boolean encontrado = false;

        for (Producto p : carrito) {
            if (p.getIdProducto() == idProducto) {
                // La cantidad se manejará en un objeto independiente.
                encontrado = true;
                break;
            }
        }

        List<Integer> cantidades =
                (List<Integer>) sesion.getAttribute("cantidades");

        if (cantidades == null) {
            cantidades = new ArrayList<>();
        }

        if (encontrado) {
            for (int i = 0; i < carrito.size(); i++) {
                if (carrito.get(i).getIdProducto() == idProducto) {
                    cantidades.set(i, cantidades.get(i) + cantidad);
                    break;
                }
            }
        } else {
            carrito.add(seleccionado);
            cantidades.add(cantidad);
        }

        sesion.setAttribute("carrito", carrito);
        sesion.setAttribute("cantidades", cantidades);

        response.sendRedirect(request.getContextPath() + "/CarritoServlet");
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null || sesion.getAttribute("usuario") == null
                || !"cliente".equalsIgnoreCase(
                        (String) sesion.getAttribute("rol"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        request.getRequestDispatcher("/vistas/carrito.jsp")
               .forward(request, response);
    }
}
