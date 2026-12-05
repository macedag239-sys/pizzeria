
package com.pizzeria.dao;

import com.pizzeria.util.Conexion;
import java.sql.*;
import java.util.*;

public class ReporteDAO {

    public double obtenerTotalVentas() {
        String sql = "SELECT COALESCE(SUM(importe),0) FROM pagos";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getDouble(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int contarPedidos() {
        String sql = "SELECT COUNT(*) FROM pedidos";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int contarClientes() {
        String sql = "SELECT COUNT(*) FROM clientes";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<String[]> pedidosPorEstado() {
        List<String[]> lista = new ArrayList<>();
        String sql = "SELECT estado, COUNT(*) FROM pedidos GROUP BY estado";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new String[]{
                    rs.getString(1),
                    String.valueOf(rs.getInt(2))
                });
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public List<String[]> pagosPorMetodo() {
        List<String[]> lista = new ArrayList<>();
        String sql = "SELECT metodo_pago, COUNT(*), SUM(importe) "
                   + "FROM pagos GROUP BY metodo_pago";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new String[]{
                    rs.getString(1),
                    String.valueOf(rs.getInt(2)),
                    String.valueOf(rs.getDouble(3))
                });
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }
}
