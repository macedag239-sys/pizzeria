
package com.pizzeria.modelo;

import com.pizzeria.util.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class RepartidorDAO {

    // LISTAR REPARTIDORES
    public List<Repartidor> listarRepartidores() {

        List<Repartidor> lista = new ArrayList<>();

        String sql = "SELECT * FROM usuarios "
                   + "WHERE rol = 'repartidor' "
                   + "ORDER BY id_usuario DESC";

        try (Connection con = Conexion.conectar()) {

            if (con == null) return lista;

            try (PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Repartidor r = new Repartidor();

                    r.setIdUsuario(rs.getInt("id_usuario"));
                    r.setNombreUsuario(rs.getString("nombre_usuario"));
                    r.setRol(rs.getString("rol"));

                    lista.add(r);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al listar repartidores: "
                    + e.getMessage());
        }

        return lista;
    }

    // REGISTRAR REPARTIDOR
    public boolean registrarRepartidor(Repartidor r) {

        String sql = "INSERT INTO usuarios "
                   + "(nombre_usuario, contrasena, rol) "
                   + "VALUES (?, ?, 'repartidor')";

        try (Connection con = Conexion.conectar()) {

            if (con == null) return false;

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, r.getNombreUsuario());
                ps.setString(2, r.getContrasena());

                return ps.executeUpdate() > 0;
            }

        } catch (SQLException e) {
            System.out.println("Error al registrar repartidor: "
                    + e.getMessage());
        }

        return false;
    }

    // ELIMINAR REPARTIDOR
    public boolean eliminarRepartidor(int idUsuario) {

        String sql = "DELETE FROM usuarios "
                   + "WHERE id_usuario = ? AND rol = 'repartidor'";

        try (Connection con = Conexion.conectar()) {

            if (con == null) return false;

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, idUsuario);

                return ps.executeUpdate() > 0;
            }

        } catch (SQLException e) {
            System.out.println("Error al eliminar repartidor: "
                    + e.getMessage());
        }

        return false;
    }
}
