
package com.pizzeria.modelo;

import java.util.List;

public class RepartidorFacade {

    private final RepartidorDAO repartidorDAO;

    public RepartidorFacade() {
        repartidorDAO = new RepartidorDAO();
    }

    public List<Repartidor> listarRepartidores() {
        return repartidorDAO.listarRepartidores();
    }

    public boolean registrarRepartidor(String nombreUsuario,
                                       String contrasena) {

        if (nombreUsuario == null || nombreUsuario.trim().isEmpty()
                || contrasena == null || contrasena.trim().isEmpty()) {
            return false;
        }

        Repartidor repartidor = new Repartidor();

        repartidor.setNombreUsuario(nombreUsuario.trim());
        repartidor.setContrasena(contrasena);
        repartidor.setRol("repartidor");

        return repartidorDAO.registrarRepartidor(repartidor);
    }

    public boolean eliminarRepartidor(int idUsuario) {

        if (idUsuario <= 0) {
            return false;
        }

        return repartidorDAO.eliminarRepartidor(idUsuario);
    }
}
