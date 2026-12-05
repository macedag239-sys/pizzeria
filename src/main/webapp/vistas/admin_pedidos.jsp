
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.pizzeria.modelo.Repartidor"%>

<%
    if (session.getAttribute("rol") == null
            || !"admin".equalsIgnoreCase(
                (String)session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/vistas/login.jsp");
        return;
    }

    List<String[]> pedidos =
            (List<String[]>) request.getAttribute("pedidos");

    List<Repartidor> repartidores =
            (List<Repartidor>) request.getAttribute("repartidores");

    String mensaje = request.getParameter("mensaje");
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Administrar pedidos | Mi Pizzería</title>

<style>
* { box-sizing: border-box; }

body {
    margin: 0;
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #faf6ef;
    color: #30231e;
}

header {
    background: linear-gradient(120deg, #68171c, #8f2025, #a93437);
    color: white;
    padding: 28px 6%;
    box-shadow: 0 5px 18px rgba(50,20,15,.15);
}

header h1 {
    margin: 0;
    font-size: 28px;
}

header p {
    margin: 8px 0 0;
    color: #f5d9c5;
}

.contenido {
    max-width: 1200px;
    margin: 40px auto;
    padding: 0 20px;
}

.panel {
    background: #fffdf9;
    padding: 30px;
    border-radius: 18px;
    box-shadow: 0 7px 25px rgba(50,30,15,.07);
    border: 1px solid #eee3d5;
}

h2 {
    color: #8f2025;
    margin: 0;
    font-size: 23px;
}

.tabla {
    overflow-x: auto;
    margin-top: 25px;
    border-radius: 12px;
    border: 1px solid #eee3d5;
}

table {
    width: 100%;
    min-width: 950px;
    border-collapse: collapse;
}

th {
    background: #8f2025;
    color: white;
    padding: 16px;
    text-align: left;
    font-size: 14px;
}

td {
    padding: 15px 16px;
    border-bottom: 1px solid #eee3d5;
}

tbody tr:nth-child(even) {
    background: #faf3e9;
}

tbody tr:hover {
    background: #f5e6d5;
}

.estado {
    display: inline-block;
    padding: 7px 13px;
    border-radius: 20px;
    background: #f8eadb;
    color: #8f2025;
    font-size: 13px;
    font-weight: bold;
}

.detalle {
    display: inline-block;
    padding: 9px 15px;
    border-radius: 20px;
    text-decoration: none;
    background: #8f2025;
    color: white;
    font-size: 13px;
    font-weight: bold;
    transition: .3s;
}

.detalle:hover {
    background: #b63b38;
    transform: translateY(-2px);
}

.volver {
    display: inline-block;
    padding: 12px 20px;
    border-radius: 25px;
    text-decoration: none;
    font-weight: bold;
    background: #f8eadb;
    color: #8f2025;
    transition: .3s;
}

.volver:hover {
    background: #f0d8c2;
    transform: translateY(-2px);
}

.pie {
    text-align: center;
    color: #9b8c7e;
    padding: 25px;
    font-size: 13px;
}

select {
    padding: 9px;
    border: 1px solid #dfc9b6;
    border-radius: 8px;
    background: white;
    color: #30231e;
    max-width: 150px;
}

.asignar {
    padding: 9px 13px;
    border: none;
    border-radius: 20px;
    background: #8f2025;
    color: white;
    cursor: pointer;
    font-weight: bold;
}

.asignar:hover {
    background: #b63b38;
}

.mensaje {
    margin-top: 20px;
    padding: 13px;
    background: #e5f3e5;
    color: #315a35;
    border-radius: 10px;
    text-align: center;
}

@media(max-width:700px) {
    header { padding: 25px 20px; }
    .panel { padding: 18px; }
}
</style>
</head>

<body>

<header>
    <h1>🍕 Administración de pedidos</h1>
    <p>Consulta y asigna los pedidos de la pizzería.</p>
</header>

<main class="contenido">
<section class="panel">

    <h2>📋 Pedidos registrados</h2>

    <% if ("asignado".equals(mensaje)) { %>
        <div class="mensaje">
            ¡El repartidor fue asignado correctamente!
        </div>
    <% } else if ("error".equals(mensaje)) { %>
        <div class="mensaje" style="background:#f8dddd;color:#8f2025;">
            No se pudo asignar el repartidor.
        </div>
    <% } %>

    <div class="tabla">
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Cliente</th>
                <th>Fecha</th>
                <th>Total</th>
                <th>Estado</th>
                <th>Asignar repartidor</th>
                <th>Acciones</th>
            </tr>
        </thead>

        <tbody>

        <% if (pedidos != null && !pedidos.isEmpty()) {
            for (String[] p : pedidos) { %>

            <tr>
                <td><%= p[0] %></td>
                <td><%= p[1] %></td>
                <td><%= p[2] %></td>
                <td>$<%= String.format("%.2f",
                        Double.parseDouble(p[3])) %></td>

                <td>
                    <span class="estado"><%= p[4] %></span>
                </td>

                <td>
                    <form action="<%=request.getContextPath()%>/AdminPedidosServlet"
                          method="post">

                        <input type="hidden"
                               name="accion"
                               value="asignar">

                        <input type="hidden"
                               name="idPedido"
                               value="<%= p[0] %>">

                        <select name="idRepartidor" required>
                            <option value="">Seleccionar</option>

                            <% if (repartidores != null) {
                                for (Repartidor r : repartidores) { %>

                                <option value="<%=r.getIdUsuario()%>">
                                    <%=r.getNombreUsuario()%>
                                </option>

                            <% }
                            } %>
                        </select>

                        <button type="submit" class="asignar">
                            Asignar
                        </button>
                    </form>
                </td>

                <td>
                    <a class="detalle"
                       href="<%= request.getContextPath() %>/DetallePedidoServlet?idPedido=<%= p[0] %>">
                        Ver detalle
                    </a>
                </td>
            </tr>

        <% }
        } else { %>

            <tr>
                <td colspan="7" style="text-align:center; padding:30px;">
                    Todavía no hay pedidos registrados.
                </td>
            </tr>

        <% } %>

        </tbody>
    </table>
    </div>

    <br>

    <a class="volver"
       href="<%= request.getContextPath() %>/vistas/admin.jsp">
        ← Regresar al panel
    </a>

</section>
</main>

<footer class="pie">
    <strong>MI PIZZERÍA 🍕</strong>
    <p>El sabor que reúne momentos.</p>
</footer>

</body>
</html>
