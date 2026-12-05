package com.pizzeria.dao;

import com.pizzeria.util.Conexion;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class PagoDAO {

    public boolean registrarPago(int idPedido, String metodoPago) {

        String sqlPedido =
                "SELECT total, estado FROM pedidos WHERE id_pedido = ?";

        String sqlPago =
                "INSERT INTO pagos (id_pedido, metodo_pago, importe, fecha_pago) "
                + "VALUES (?, ?, ?, NOW())";

        String sqlExiste =
                "SELECT id_pago FROM pagos WHERE id_pedido = ?";

        if (idPedido <= 0 || metodoPago == null) {
            return false;
        }

        if (!metodoPago.equals("Efectivo")
                && !metodoPago.equals("Tarjeta")
                && !metodoPago.equals("Transferencia")) {
            return false;
        }

        try (Connection conexion = Conexion.conectar()) {

            if (conexion == null) {
                return false;
            }

            conexion.setAutoCommit(false);

            try {

                double total;
                String estado;

                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlPedido)) {

                    ps.setInt(1, idPedido);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            conexion.rollback();
                            return false;
                        }

                        total = rs.getDouble("total");
                        estado = rs.getString("estado");
                    }
                }

                if ("Cancelado".equalsIgnoreCase(estado)) {
                    conexion.rollback();
                    return false;
                }

                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlExiste)) {

                    ps.setInt(1, idPedido);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {
                            conexion.rollback();
                            return false;
                        }
                    }
                }

                try (PreparedStatement ps =
                        conexion.prepareStatement(sqlPago)) {

                    ps.setInt(1, idPedido);
                    ps.setString(2, metodoPago);
                    ps.setDouble(3, total);

                    ps.executeUpdate();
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

            System.out.println("Error al registrar pago: "
                    + e.getMessage());

            e.printStackTrace();
            return false;
        }
    }

    // LISTAR PAGOS
    public List<String[]> listarPagos() {

        List<String[]> lista = new ArrayList<>();

        String sql = "SELECT pa.id_pago, pa.id_pedido, "
                + "COALESCE(c.nombre, 'Cliente no encontrado') AS cliente, "
                + "pa.metodo_pago, pa.importe, pa.fecha_pago "
                + "FROM pagos pa "
                + "LEFT JOIN pedidos p ON pa.id_pedido = p.id_pedido "
                + "LEFT JOIN clientes c ON p.id_cliente = c.id_cliente "
                + "ORDER BY pa.id_pago DESC";

        try (Connection conexion = Conexion.conectar()) {

            if (conexion == null) {
                System.out.println("No se pudo conectar a la base de datos.");
                return lista;
            }

            try (PreparedStatement ps = conexion.prepareStatement(sql);
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    String[] pago = new String[6];

                    pago[0] = rs.getString("id_pago");
                    pago[1] = rs.getString("id_pedido");
                    pago[2] = rs.getString("cliente");
                    pago[3] = rs.getString("metodo_pago");
                    pago[4] = rs.getString("importe");
                    pago[5] = rs.getString("fecha_pago");

                    lista.add(pago);
                }
            }

        } catch (SQLException e) {

            System.out.println("Error al consultar pagos: "
                    + e.getMessage());

            e.printStackTrace();
        }

        return lista;
    }
}