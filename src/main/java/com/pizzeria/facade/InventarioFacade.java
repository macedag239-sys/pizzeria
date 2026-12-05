
package com.pizzeria.facade;

import com.pizzeria.dao.InventarioDAO;
import com.pizzeria.modelo.Inventario;
import java.util.List;

public class InventarioFacade {

    private final InventarioDAO inventarioDAO = new InventarioDAO();

    public List<Inventario> obtenerInventario() {
        return inventarioDAO.listarInventario();
    }

    public boolean registrarIngrediente(Inventario inv) {

        if (inv == null
                || inv.getIngrediente() == null
                || inv.getIngrediente().trim().isEmpty()
                || inv.getUnidad() == null
                || inv.getUnidad().trim().isEmpty()
                || inv.getCantidad() < 0
                || inv.getIdProducto() <= 0) {
            return false;
        }

        inv.setIngrediente(inv.getIngrediente().trim());
        inv.setUnidad(inv.getUnidad().trim());

        return inventarioDAO.registrarIngrediente(inv);
    }

    public boolean actualizarCantidad(int idInventario, double cantidad) {

        if (idInventario <= 0 || cantidad < 0) {
            return false;
        }

        return inventarioDAO.actualizarCantidad(idInventario, cantidad);
    }
}
