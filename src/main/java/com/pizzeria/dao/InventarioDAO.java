
package com.pizzeria.dao;

import com.pizzeria.modelo.Inventario;
import com.pizzeria.util.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class InventarioDAO {

    public List<Inventario> listarInventario() {

        List<Inventario> lista = new ArrayList<>();

        String sql = "SELECT * FROM inventario ORDER BY id_inventario";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Inventario inv = new Inventario();

                inv.setIdInventario(rs.getInt("id_inventario"));
                inv.setIdProducto(rs.getInt("id_producto"));
                inv.setIngrediente(rs.getString("ingrediente"));
                inv.setCantidad(rs.getDouble("cantidad"));
                inv.setUnidad(rs.getString("unidad"));

                lista.add(inv);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }

    public boolean registrarIngrediente(Inventario inv) {

        String sql = "INSERT INTO inventario "
                   + "(id_producto, ingrediente, cantidad, unidad) "
                   + "VALUES (?, ?, ?, ?)";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, inv.getIdProducto());
            ps.setString(2, inv.getIngrediente());
            ps.setDouble(3, inv.getCantidad());
            ps.setString(4, inv.getUnidad());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean actualizarCantidad(int idInventario, double cantidad) {

        String sql = "UPDATE inventario SET cantidad = ? "
                   + "WHERE id_inventario = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setDouble(1, cantidad);
            ps.setInt(2, idInventario);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
