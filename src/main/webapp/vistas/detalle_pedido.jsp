
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>

<%
    String rol = (String) session.getAttribute("rol");

    if (session.getAttribute("usuario") == null ||
        (!"cajero".equalsIgnoreCase(rol) &&
         !"admin".equalsIgnoreCase(rol))) {

        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<String[]> detalles =
        (List<String[]>) request.getAttribute("detalles");

    Integer idPedidoObj = (Integer) request.getAttribute("idPedido");
    int idPedido = idPedidoObj == null ? 0 : idPedidoObj;

    double total = 0;
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Detalle del pedido</title>

<style>
* { box-sizing: border-box; }

body {
    font-family: Arial, sans-serif;
    background: #eef3f9;
    padding: 30px;
    color: #263445;
}

.contenedor {
    max-width: 1000px;
    margin: auto;
    background: white;
    padding: 30px;
    border-radius: 14px;
    box-shadow: 0 5px 20px rgba(30,60,90,.08);
}

h1 {
    color: #174574;
    text-align: center;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 25px;
}

th {
    background: #174574;
    color: white;
    padding: 14px;
}

td {
    padding: 13px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}

tr:nth-child(even) {
    background: #f3f7fc;
}

.total {
    text-align: right;
    font-size: 22px;
    font-weight: bold;
    margin-top: 25px;
    color: #174574;
}

.boton {
    display: inline-block;
    background: #1479d0;
    color: white;
    padding: 12px 18px;
    border-radius: 7px;
    text-decoration: none;
    margin-top: 20px;
    font-weight: bold;
}

.mensaje {
    padding: 12px;
    border-radius: 7px;
    margin-top: 15px;
}

@media(max-width:700px) {
    .contenedor { padding: 15px; }
    .tabla { overflow-x: auto; }
}
</style>
</head>

<body>

<div class="contenedor">

    <h1>🍕 Detalle del pedido #<%= idPedido %></h1>

    <%
        String pago = request.getParameter("pago");

        if ("ok".equals(pago)) {
    %>
        <p class="mensaje" style="background:#d4edda;color:#155724;">
            ¡Pago registrado correctamente!
        </p>
    <%
        } else if ("error".equals(pago)) {
    %>
        <p class="mensaje" style="background:#f8d7da;color:#721c24;">
            No se pudo registrar el pago.
        </p>
    <%
        }
    %>

    <% if (detalles != null && !detalles.isEmpty()) { %>

    <div class="tabla">
    <table>
        <tr>
            <th>Pizza</th>
            <th>Tamaño</th>
            <th>Precio unitario</th>
            <th>Cantidad</th>
            <th>Subtotal</th>
        </tr>

        <% for (String[] d : detalles) {
            double subtotal = Double.parseDouble(d[4]);
            total += subtotal;
        %>

        <tr>
            <td><%= d[0] %></td>
            <td><%= d[1] %></td>
            <td>$<%= String.format("%.2f", Double.parseDouble(d[2])) %></td>
            <td><%= d[3] %></td>
            <td>$<%= String.format("%.2f", subtotal) %></td>
        </tr>

        <% } %>
    </table>
    </div>

    <div class="total">
        Total: $<%= String.format("%.2f", total) %>
    </div>

    <% } else { %>

        <p>No se encontraron productos para este pedido.</p>

    <% } %>

    <% if ("admin".equalsIgnoreCase(rol)) { %>

        <a class="boton"
           href="<%= request.getContextPath() %>/AdminPedidosServlet">
            ← Regresar a pedidos
        </a>

    <% } else { %>

        <a class="boton"
           href="<%= request.getContextPath() %>/PedidosCajeroServlet">
            ← Regresar a pedidos
        </a>

    <% } %>

</div>

</body>
</html>
