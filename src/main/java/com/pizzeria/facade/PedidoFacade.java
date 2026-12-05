
package com.pizzeria.facade;

import com.pizzeria.dao.PedidoDAO;
import com.pizzeria.modelo.Producto;
import java.util.List;

public class PedidoFacade {

    private final PedidoDAO pedidoDAO = new PedidoDAO();

    public boolean confirmarPedido(int idCliente,
                                   List<Producto> carrito,
                                   List<Integer> cantidades) {

        if (idCliente <= 0 || carrito == null || carrito.isEmpty()
                || cantidades == null
                || carrito.size() != cantidades.size()) {
            return false;
        }

        return pedidoDAO.guardarPedido(
                idCliente, carrito, cantidades
        );
    }

    public List<String[]> obtenerPedidos() {
        return pedidoDAO.listarPedidos();
    }

    public boolean cambiarEstado(int idPedido, String estado) {

        if (idPedido <= 0 || estado == null || estado.trim().isEmpty()) {
            return false;
        }

        return pedidoDAO.actualizarEstado(idPedido, estado);
    }

    public List<String[]> obtenerDetallePedido(int idPedido) {

        if (idPedido <= 0) {
            return new java.util.ArrayList<>();
        }

        return pedidoDAO.obtenerDetallePedido(idPedido);
    }

    public List<String[]> obtenerPedidosRepartidor(int idRepartidor) {

        if (idRepartidor <= 0) {
            return new java.util.ArrayList<>();
        }

        return pedidoDAO.listarPedidosRepartidor(idRepartidor);
    }

    public boolean cambiarEstadoRepartidor(
            int idPedido, int idRepartidor, String estado) {

        if (idPedido <= 0 || idRepartidor <= 0 || estado == null) {
            return false;
        }

        return pedidoDAO.actualizarEstadoRepartidor(
                idPedido, idRepartidor, estado
        );
    }

    public boolean asignarRepartidor(int idPedido, int idRepartidor) {

        if (idPedido <= 0 || idRepartidor <= 0) {
            return false;
        }

        return pedidoDAO.asignarRepartidor(idPedido, idRepartidor);
    }
}
