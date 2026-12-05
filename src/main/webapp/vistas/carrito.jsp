
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.pizzeria.modelo.Producto"%>
<%
    if (session.getAttribute("usuario") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Producto> carrito =
        (List<Producto>) session.getAttribute("carrito");

    List<Integer> cantidades =
        (List<Integer>) session.getAttribute("cantidades");

    double total = 0;
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Mi carrito</title>
    <style>
        body {
            font-family: Arial;
            background: #fff3e0;
            padding: 25px;
        }
        h1 { color: #b22222; text-align: center; }
        table {
            width: 100%;
            background: white;
            border-collapse: collapse;
        }
        th, td {
            padding: 15px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th { background: #b22222; color: white; }
        .total {
            text-align: right;
            font-size: 23px;
            font-weight: bold;
            margin-top: 25px;
        }
        a {
            display: inline-block;
            background: #b22222;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 6px;
            margin-top: 20px;
        }
    </style>
</head>
<body>

<h1>🛒 Mi carrito</h1>

<table>
    <tr>
        <th>Pizza</th>
        <th>Tamaño</th>
        <th>Precio</th>
        <th>Cantidad</th>
        <th>Subtotal</th>
    </tr>

    <% if (carrito != null && cantidades != null) {
        for (int i = 0; i < carrito.size(); i++) {
            Producto p = carrito.get(i);
            int cantidad = cantidades.get(i);
            double subtotal = p.getPrecio() * cantidad;
            total += subtotal;
    %>

    <tr>
        <td><%= p.getNombre() %></td>
        <td><%= p.getTamano() %></td>
        <td>$<%= String.format("%.2f", p.getPrecio()) %></td>
        <td><%= cantidad %></td>
        <td>$<%= String.format("%.2f", subtotal) %></td>
    </tr>

    <% } } %>
</table>

<div class="total">
    Total: $<%= String.format("%.2f", total) %>
</div>
<form action="${pageContext.request.contextPath}/ConfirmarPedidoServlet"
      method="POST">

    <button type="submit"
            style="background:#28a745;
                   color:white;
                   padding:12px 25px;
                   border:none;
                   border-radius:8px;
                   cursor:pointer;
                   font-size:16px;">
        Confirmar pedido
    </button>

</form>
 
<a href="${pageContext.request.contextPath}/MenuServlet">
    Seguir comprando
</a>      

</body>
</html>
