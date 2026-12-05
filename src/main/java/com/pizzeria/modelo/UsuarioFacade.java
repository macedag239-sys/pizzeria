/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pizzeria.modelo;

import com.pizzeria.modelo.Usuario;

public class UsuarioFacade {
    private final UsuarioDAO usuarioDAO;

    public UsuarioFacade() {
        usuarioDAO = new UsuarioDAO();
    }

    public Usuario iniciarSesion(String nombreUsuario,
                                 String contrasena) {

        if (nombreUsuario == null || nombreUsuario.trim().isEmpty()
                || contrasena == null || contrasena.trim().isEmpty()) {
            return null;
        }

        return usuarioDAO.validarUsuario(
            nombreUsuario.trim(),
            contrasena
        );
    }
}
