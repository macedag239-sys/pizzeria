
package com.pizzeria.facade;

import com.pizzeria.dao.UsuarioDAO;
import com.pizzeria.modelo.Usuario;
import java.util.List;
import com.pizzeria.dao.ProductoDAO;


public class UsuarioFacade {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    // Consultar todos los usuarios
    public List<Usuario> obtenerUsuarios() {
        return usuarioDAO.listarUsuarios();
    }

    // Validar inicio de sesión
    public Usuario validarUsuario(String nombreUsuario, String contrasena) {

        if (nombreUsuario == null || nombreUsuario.trim().isEmpty()
                || contrasena == null || contrasena.trim().isEmpty()) {
            return null;
        }

        return usuarioDAO.validarUsuario(nombreUsuario, contrasena);
    }
    
public boolean registrarUsuario(String nombreUsuario,
                                String contrasena,
                                String rol) {

    if (nombreUsuario == null || nombreUsuario.trim().isEmpty()
            || contrasena == null || contrasena.trim().isEmpty()
            || rol == null || rol.trim().isEmpty()) {
        return false;
    }

    if (!rol.equals("cliente") && !rol.equals("cajero")) {
        return false;
    }

    Usuario usuario = new Usuario();

    usuario.setNombreUsuario(nombreUsuario.trim());
    usuario.setContrasena(contrasena);
    usuario.setRol(rol);

    return usuarioDAO.registrarUsuario(usuario);
}

}
