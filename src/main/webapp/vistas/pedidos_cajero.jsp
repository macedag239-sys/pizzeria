
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>

<%
    if (session.getAttribute("usuario") == null ||
        !"cajero".equalsIgnoreCase((String)session.getAttribute("rol"))) {

        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<String[]> pedidos =
        (List<String[]>) request.getAttribute("pedidos");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Pedidos - Cajero</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f3f4f6;
            margin: 0;
            padding: 30px;
        }

        h1 {
            color: #b22222;
            text-align: center;
        }

        .contenedor {
            max-width: 1100px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th {
            background: #b22222;
            color: white;
            padding: 13px;
        }

        td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background: #f8f8f8;
        }

        .estado {
            font-weight: bold;
            color: #b22222;
        }

        .boton {
            display: inline-block;
            background: #b22222;
            color: white;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 7px;
            margin-top: 20px;
        }

        .vacio {
            text-align: center;
            padding: 25px;
            color: #666;
        }
    </style>
</head>

<body>

<div class="contenedor">

    <h1>📋 Pedidos de clientes</h1>

    <p>Bienvenido, cajero.</p>
    <% if (pedidos != null && !pedidos.isEmpty()) { %>

    <table>
        <tr>
            <th>ID</th>
            <th>Cliente</th>
            <th>Fecha</th>
            <th>Total</th>
            <th>Estado</th>
            <th>Registrar pago</th>
        </tr>

        <% for (String[] p : pedidos) { %>

        <tr>
            <td><%= p[0] %></td>
            <td><%= p[1] %></td>
            <td><%= p[2] %></td>
            <td>$<%= String.format("%.2f",
                    Double.parseDouble(p[3])) %></td>
            <td class="estado"><%= p[4] %></td>
            <td>
    <td>
    <form action="<%= request.getContextPath() %>/ActualizarEstadoServlet"
          method="POST">

        <input type="hidden"
               name="idPedido"
               value="<%= p[0] %>">

        <select name="estado" required>
            <option value="Pendiente">Pendiente</option>
            <option value="En preparación">En preparación</option>
            <option value="En camino">En camino</option>
            <option value="Entregado">Entregado</option>
            <option value="Cancelado">Cancelado</option>
        </select>

        <button type="submit">Guardar</button>
    </form>
               <td>
                   
            <td>
            <a href="${pageContext.request.contextPath}/DetallePedidoServlet?idPedido=<%= p[0] %>"
               style="background:#007bff;
                      color:white;
                      padding:8px 12px;
                      text-decoration:none;
                      border-radius:5px;">
                Ver detalle
            </a>
            </td>

</td>
</td>
</td>
        </tr>
        <td>
    <td>
    <form action="<%= request.getContextPath() %>/PagoServlet"
          method="POST">

        <input type="hidden"
               name="idPedido"
               value="<%= p[0] %>">

        <select name="metodoPago" required>
            <option value="Efectivo">Efectivo</option>
            <option value="Tarjeta">Tarjeta</option>
            <option value="Transferencia">Transferencia</option>
        </select>

        <button type="submit">Registrar pago</button>

    </form>
</td>
</td>

        <% } %>

    </table>

    <% } else { %>

        <div class="vacio">
            <h3>No hay pedidos registrados.</h3>
        </div>

    <% } %>

    <a class="boton"
       href="<%= request.getContextPath() %>/vistas/cajero.jsp">
        Regresar
    </a>

    <a class="boton"
       href="<%= request.getContextPath() %>/PedidosCajeroServlet">
        Actualizar pedidos
    </a>

</div>

</body>
</html>
