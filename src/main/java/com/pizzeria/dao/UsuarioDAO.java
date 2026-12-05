package com.pizzeria.dao;

import com.pizzeria.modelo.Usuario;
import com.pizzeria.util.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {

    public Usuario validarUsuario(String nombreUsuario, String contrasena) {

        String sql = "SELECT * FROM usuarios "
                   + "WHERE nombre_usuario = ? AND contrasena = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, nombreUsuario);
            ps.setString(2, contrasena);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Usuario usuario = new Usuario();

                    usuario.setIdUsuario(rs.getInt("id_usuario"));
                    usuario.setNombreUsuario(rs.getString("nombre_usuario"));
                    usuario.setContrasena(rs.getString("contrasena"));
                    usuario.setRol(rs.getString("rol"));

                    return usuario;
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public List<Usuario> listarUsuarios() {

        List<Usuario> lista = new ArrayList<>();

        String sql = "SELECT id_usuario, nombre_usuario, rol "
                   + "FROM usuarios ORDER BY id_usuario DESC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Usuario usuario = new Usuario();

                usuario.setIdUsuario(rs.getInt("id_usuario"));
                usuario.setNombreUsuario(rs.getString("nombre_usuario"));
                usuario.setRol(rs.getString("rol"));

                lista.add(usuario);
            }

        } catch (SQLException e) {
            System.out.println("Error al listar usuarios: " + e.getMessage());
            e.printStackTrace();
        }

        return lista;
    }
    

public boolean registrarUsuario(Usuario usuario) {

    String sqlUsuario = "INSERT INTO usuarios "
            + "(nombre_usuario, contrasena, rol) VALUES (?, ?, ?)";

    String sqlCliente = "INSERT INTO clientes "
            + "(id_usuario, nombre) VALUES (?, ?)";

    Connection conexion = null;

    try {
        conexion = Conexion.conectar();
        conexion.setAutoCommit(false);

        int idUsuario;

        try (PreparedStatement ps = conexion.prepareStatement(
                sqlUsuario, java.sql.Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, usuario.getNombreUsuario());
            ps.setString(2, usuario.getContrasena());
            ps.setString(3, usuario.getRol());

            ps.executeUpdate();

            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (!rs.next()) {
                    throw new SQLException("No se obtuvo el ID del usuario.");
                }

                idUsuario = rs.getInt(1);
            }
        }

        if ("cliente".equals(usuario.getRol())) {

            try (PreparedStatement ps = conexion.prepareStatement(sqlCliente)) {
                ps.setInt(1, idUsuario);
                ps.setString(2, usuario.getNombreUsuario());
                ps.executeUpdate();
            }
        }

        conexion.commit();
        return true;

    } catch (SQLException e) {

        if (conexion != null) {
            try {
                conexion.rollback();
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }

        System.out.println("Error al registrar usuario: " + e.getMessage());
        return false;

    } finally {

        if (conexion != null) {
            try {
                conexion.setAutoCommit(true);
                conexion.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}


}
