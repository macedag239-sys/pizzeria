/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pizzeria.modelo;

import com.pizzeria.modelo.Usuario;
import com.pizzeria.util.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class UsuarioDAO {
    public Usuario validarUsuario(String nombreUsuario,
                                  String contrasena) {

        String sql = "SELECT * FROM usuarios "
                   + "WHERE nombre_usuario = ? "
                   + "AND contrasena = ?";

        try (Connection con = Conexion.conectar()) {

            if (con == null) {
                return null;
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, nombreUsuario);
                ps.setString(2, contrasena);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {

                        Usuario usuario = new Usuario();

                        usuario.setIdUsuario(rs.getInt("id_usuario"));
                        usuario.setNombreUsuario(
                            rs.getString("nombre_usuario"));
                        usuario.setContrasena(
                            rs.getString("contrasena"));
                        usuario.setRol(rs.getString("rol"));

                        return usuario;
                    }
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al validar usuario: "
                               + e.getMessage());
        }

        return null;
    }
}
