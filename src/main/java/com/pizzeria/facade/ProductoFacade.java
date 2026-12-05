/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pizzeria.facade;

import com.pizzeria.dao.ProductoDAO;
import com.pizzeria.modelo.Producto;
import java.util.List;

public class ProductoFacade {
    private final ProductoDAO productoDAO;

    public ProductoFacade() {
        productoDAO = new ProductoDAO();
    }

    public List<Producto> obtenerProductos() {
        return productoDAO.listarProductos();
    }
    
public boolean registrarProducto(Producto producto) {
    if (producto == null
            || producto.getNombre() == null
            || producto.getNombre().trim().isEmpty()
            || producto.getPrecio() <= 0) {
        return false;
    }

    return productoDAO.registrarProducto(producto);
}

public boolean actualizarProducto(Producto producto) {
    if (producto == null
            || producto.getIdProducto() <= 0
            || producto.getNombre() == null
            || producto.getNombre().trim().isEmpty()
            || producto.getPrecio() <= 0) {
        return false;
    }

    return productoDAO.actualizarProducto(producto);
}

public boolean cambiarEstadoProducto(int id, int activo) {
    if (id <= 0 || (activo != 0 && activo != 1)) {
        return false;
    }

    return productoDAO.cambiarEstadoProducto(id, activo);
}

public List<Producto> listarTodosProductos() {
    return productoDAO.listarTodosProductos();
}

}
