
package com.pizzeria.dao;

import com.pizzeria.modelo.Producto;
import com.pizzeria.util.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.List;
import java.util.ArrayList;

public class PedidoDAO {

    public boolean guardarPedido(int idCliente,
                                 List<Producto> carrito,
                                 List<Integer> cantidades) {

        String sqlPedido = "INSERT INTO pedidos "
                + "(id_cliente, id_empleado, fecha, total, estado) "
                + "VALUES (?, NULL, NOW(), ?, 'Pendiente')";

        String sqlDetalle = "INSERT INTO detalle_pedido "
                + "(id_pedido, id_producto, cantidad, subtotal) "
                + "VALUES (?, ?, ?, ?)";

        if (carrito == null || cantidades == null
                || carrito.isEmpty()
                || carrito.size() != cantidades.size()) {
            return false;
        }

        double total = 0;

        for (int i = 0; i < carrito.size(); i++) {
            if (cantidades.get(i) == null || cantidades.get(i) <= 0) {
                return false;
            }

            total += carrito.get(i).getPrecio() * cantidades.get(i);
        }

        try (Connection conexion = Conexion.conectar()) {

            if (conexion == null) {
                return false;
            }

            conexion.setAutoCommit(false);

            try {
                int idPedido;

                try (PreparedStatement psPedido = conexion.prepareStatement(
                        sqlPedido, Statement.RETURN_GENERATED_KEYS)) {

                    psPedido.setInt(1, idCliente);
                    psPedido.setDouble(2, total);
                    psPedido.executeUpdate();

                    try (ResultSet rs = psPedido.getGeneratedKeys()) {
                        if (!rs.next()) {
                            throw new SQLException(
                                    "No se pudo obtener el ID del pedido.");
                        }

                        idPedido = rs.getInt(1);
                    }
                }

                try (PreparedStatement psDetalle =
                        conexion.prepareStatement(sqlDetalle)) {

                    for (int i = 0; i < carrito.size(); i++) {

                        Producto producto = carrito.get(i);
                        int cantidad = cantidades.get(i);
                        double subtotal =
                                producto.getPrecio() * cantidad;

                        psDetalle.setInt(1, idPedido);
                        psDetalle.setInt(2, producto.getIdProducto());
                        psDetalle.setInt(3, cantidad);
                        psDetalle.setDouble(4, subtotal);

                        psDetalle.addBatch();
                    }

                    psDetalle.executeBatch();
                }

                conexion.commit();
                return true;

            } catch (SQLException e) {
                conexion.rollback();
                e.printStackTrace();
                return false;

            } finally {
                conexion.setAutoCommit(true);
            }

        } catch (SQLException e) {
            System.out.println("Error al guardar pedido: "
                    + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    // LISTAR TODOS LOS PEDIDOS
    public List<String[]> listarPedidos() {

        List<String[]> pedidos = new ArrayList<>();

        String sql = "SELECT p.id_pedido, c.nombre, p.fecha, "
                + "p.total, p.estado "
                + "FROM pedidos p "
                + "INNER JOIN clientes c ON p.id_cliente = c.id_cliente "
                + "ORDER BY p.id_pedido DESC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                String[] pedido = new String[5];

                pedido[0] = String.valueOf(rs.getInt("id_pedido"));
                pedido[1] = rs.getString("nombre");
                pedido[2] = String.valueOf(rs.getTimestamp("fecha"));
                pedido[3] = String.valueOf(rs.getDouble("total"));
                pedido[4] = rs.getString("estado");

                pedidos.add(pedido);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return pedidos;
    }

    // ACTUALIZAR ESTADO GENERAL
    public boolean actualizarEstado(int idPedido, String estado) {

        String sql = "UPDATE pedidos SET estado = ? WHERE id_pedido = ?";

        String[] estadosPermitidos = {
            "Pendiente",
            "En preparación",
            "En camino",
            "Entregado",
            "Cancelado"
        };

        boolean valido = false;

        for (String e : estadosPermitidos) {
            if (e.equals(estado)) {
                valido = true;
                break;
            }
        }

        if (!valido) {
            return false;
        }

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setInt(2, idPedido);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // OBTENER DETALLE
    public List<String[]> obtenerDetallePedido(int idPedido) {

        List<String[]> detalles = new ArrayList<>();

        String sql = "SELECT pr.nombre, pr.tamano, "
                + "pr.precio, dp.cantidad, dp.subtotal "
                + "FROM detalle_pedido dp "
                + "INNER JOIN productos pr "
                + "ON dp.id_producto = pr.id_producto "
                + "WHERE dp.id_pedido = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idPedido);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    String[] detalle = new String[5];

                    detalle[0] = rs.getString("nombre");
                    detalle[1] = rs.getString("tamano");
                    detalle[2] = String.valueOf(rs.getDouble("precio"));
                    detalle[3] = String.valueOf(rs.getInt("cantidad"));
                    detalle[4] = String.valueOf(rs.getDouble("subtotal"));

                    detalles.add(detalle);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return detalles;
    }

    // PEDIDOS ASIGNADOS AL REPARTIDOR
    public List<String[]> listarPedidosRepartidor(int idRepartidor) {

        List<String[]> pedidos = new ArrayList<>();

        String sql = "SELECT p.id_pedido, c.nombre, p.fecha, "
                + "p.total, p.estado "
                + "FROM pedidos p "
                + "INNER JOIN clientes c ON p.id_cliente = c.id_cliente "
                + "WHERE p.id_empleado = ? "
                + "ORDER BY p.id_pedido DESC";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idRepartidor);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    String[] pedido = new String[5];

                    pedido[0] = String.valueOf(rs.getInt("id_pedido"));
                    pedido[1] = rs.getString("nombre");
                    pedido[2] = String.valueOf(rs.getTimestamp("fecha"));
                    pedido[3] = String.valueOf(rs.getDouble("total"));
                    pedido[4] = rs.getString("estado");

                    pedidos.add(pedido);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return pedidos;
    }

    // ACTUALIZAR ESTADO DEL REPARTIDOR
    public boolean actualizarEstadoRepartidor(
            int idPedido, int idRepartidor, String estado) {

        if (!"En camino".equals(estado)
                && !"Entregado".equals(estado)) {
            return false;
        }

        String sql = "UPDATE pedidos SET estado = ? "
                + "WHERE id_pedido = ? AND id_empleado = ? "
                + "AND estado IN ('Pendiente', 'En preparación', 'En camino')";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setString(1, estado);
            ps.setInt(2, idPedido);
            ps.setInt(3, idRepartidor);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // ASIGNAR REPARTIDOR A UN PEDIDO
    public boolean asignarRepartidor(int idPedido, int idRepartidor) {

        String sql = "UPDATE pedidos SET id_empleado = ? "
                + "WHERE id_pedido = ?";

        try (Connection conexion = Conexion.conectar();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            ps.setInt(1, idRepartidor);
            ps.setInt(2, idPedido);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
