
package com.pizzeria.controlador;

import com.pizzeria.facade.ProductoFacade;
import com.pizzeria.modelo.Producto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/GuardarProductoServlet")
public class GuardarProductoServlet extends HttpServlet {

    private final ProductoFacade facade = new ProductoFacade();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null || !"admin".equals(sesion.getAttribute("rol"))) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            String nombre = request.getParameter("nombre");
            String tamano = request.getParameter("tamano");
            String descripcion = request.getParameter("descripcion");
            double precio = Double.parseDouble(request.getParameter("precio"));

            Producto producto = new Producto();
            producto.setNombre(nombre);
            producto.setTamano(tamano);
            producto.setPrecio(precio);
            producto.setDescripcion(descripcion);

            boolean guardado = facade.registrarProducto(producto);

            if (guardado) {
                response.sendRedirect(request.getContextPath()
                        + "/AdminProductosServlet?registro=ok");
            } else {
                response.sendRedirect(request.getContextPath()
                        + "/AdminProductosServlet?registro=error");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath()
                    + "/AdminProductosServlet?registro=error");
        }
    }
}
