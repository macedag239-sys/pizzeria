package com.pizzeria.facade;

import com.pizzeria.dao.PagoDAO;
import java.util.List;

public class PagoFacade {
     private final PagoDAO pagoDAO = new PagoDAO();

    public boolean registrarPago(int idPedido, String metodoPago) {

        if (idPedido <= 0 || metodoPago == null
                || metodoPago.trim().isEmpty()) {
            return false;
        }

        return pagoDAO.registrarPago(idPedido, metodoPago);
    }
    
    public List<String[]> obtenerPagos() {
    return pagoDAO.listarPagos();
}
}
