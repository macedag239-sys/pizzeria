
package com.pizzeria.facade;

import com.pizzeria.dao.ReporteDAO;
import java.util.List;

public class ReporteFacade {

    private final ReporteDAO dao = new ReporteDAO();

    public double obtenerTotalVentas() {
        return dao.obtenerTotalVentas();
    }

    public int contarPedidos() {
        return dao.contarPedidos();
    }

    public int contarClientes() {
        return dao.contarClientes();
    }

    public List<String[]> pedidosPorEstado() {
        return dao.pedidosPorEstado();
    }

    public List<String[]> pagosPorMetodo() {
        return dao.pagosPorMetodo();
    }
}
