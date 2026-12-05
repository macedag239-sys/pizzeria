/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.pizzeria.dao;

import com.pizzeria.modelo.Producto;
import com.pizzeria.util.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductoDAO {
     public List<Producto> listarProductos() {

        List<Producto> lista = new ArrayList<>();

        String sql = "SELECT * FROM productos WHERE activo = 1";

        try (Connection con = Conexion.conectar()) {

            if (con == null) {
                return lista;
            }

            try (PreparedStatement ps = con.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Producto producto = new Producto();

                    producto.setIdProducto(rs.getInt("id_producto"));
                    producto.setNombre(rs.getString("nombre"));
                    producto.setTamano(rs.getString("tamano"));
                    producto.setPrecio(rs.getDouble("precio"));
                    producto.setDescripcion(
                        rs.getString("descripcion"));
                    producto.setActivo(rs.getBoolean("activo"));

                    lista.add(producto);
                }
            }

        } catch (SQLException e) {
            System.out.println("Error al consultar productos: "
                               + e.getMessage());
        }

        return lista;
    }
     
public boolean registrarProducto(Producto producto) {
    String sql = "INSERT INTO productos "
            + "(nombre, tamano, precio, descripcion, activo) "
            + "VALUES (?, ?, ?, ?, 1)";

    try (Connection con = Conexion.conectar();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, producto.getNombre());
        ps.setString(2, producto.getTamano());
        ps.setDouble(3, producto.getPrecio());
        ps.setString(4, producto.getDescripcion());

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        System.out.println("Error al registrar producto: " + e.getMessage());
        return false;
    }
}

public boolean actualizarProducto(Producto producto) {
    String sql = "UPDATE productos SET nombre=?, tamano=?, "
            + "precio=?, descripcion=? WHERE id_producto=?";

    try (Connection con = Conexion.conectar();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, producto.getNombre());
        ps.setString(2, producto.getTamano());
        ps.setDouble(3, producto.getPrecio());
        ps.setString(4, producto.getDescripcion());
        ps.setInt(5, producto.getIdProducto());

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        System.out.println("Error al actualizar producto: " + e.getMessage());
        return false;
    }
}

public boolean cambiarEstadoProducto(int id, int activo) {
    String sql = "UPDATE productos SET activo=? WHERE id_producto=?";

    try (Connection con = Conexion.conectar();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, activo);
        ps.setInt(2, id);

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        System.out.println("Error al cambiar estado: " + e.getMessage());
        return false;
    }
}

public List<Producto> listarTodosProductos() {
    List<Producto> lista = new ArrayList<>();

    String sql = "SELECT * FROM productos ORDER BY id_producto DESC";

    try (Connection con = Conexion.conectar();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            Producto p = new Producto();

            p.setIdProducto(rs.getInt("id_producto"));
            p.setNombre(rs.getString("nombre"));
            p.setTamano(rs.getString("tamano"));
            p.setPrecio(rs.getDouble("precio"));
            p.setDescripcion(rs.getString("descripcion"));
            p.setActivo(rs.getBoolean("activo"));

            lista.add(p);
        }

    } catch (SQLException e) {
        System.out.println("Error al listar productos: " + e.getMessage());
    }

    return lista;
}

}
