<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>

<%
    if (!"admin".equalsIgnoreCase((String)session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<String[]> pagos = (List<String[]>)request.getAttribute("pagos");
    double total = 0;

    if (pagos != null) {
        for (String[] p : pagos) {
            if (p[4] != null) {
                total += Double.parseDouble(p[4]);
            }
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Pagos | Mi Pizzería</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #faf6ef;
    color: #30231e;
}

.encabezado {
    background: linear-gradient(120deg, #68171c, #8f2025, #a93437);
    color: white;
    padding: 28px 6%;
    box-shadow: 0 5px 18px rgba(50,20,15,.15);
}

.encabezado h1 {
    margin: 0;
    font-size: 28px;
}

.encabezado p {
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
    min-width: 750px;
    border-collapse: collapse;
}

th, td {
    padding: 15px 16px;
    text-align: left;
    border-bottom: 1px solid #eee3d5;
}

th {
    background: #8f2025;
    color: white;
    font-size: 14px;
}

tbody tr:nth-child(even) {
    background: #faf3e9;
}

tbody tr:hover {
    background: #f5e6d5;
}

.total {
    margin-top: 25px;
    padding: 22px;
    border-radius: 12px;
    background: #f8eadb;
    border-left: 5px solid #b18443;
    color: #8f2025;
    font-size: 21px;
    font-weight: bold;
}

.regresar {
    display: inline-block;
    margin-top: 25px;
    padding: 12px 20px;
    background: #8f2025;
    color: white;
    border-radius: 25px;
    text-decoration: none;
    font-weight: bold;
    transition: .3s;
}

.regresar:hover {
    background: #b63b38;
    transform: translateY(-2px);
}

.pie {
    text-align: center;
    color: #9b8c7e;
    padding: 25px;
    font-size: 13px;
}

@media(max-width:700px) {
    .encabezado {
        padding: 25px 20px;
    }

    .panel {
        padding: 18px;
    }
}
</style>
</head>

<body>

<header class="encabezado">
    <h1>🍕 Historial de pagos</h1>
    <p>Consulta los pagos registrados en la pizzería.</p>
</header>

<main class="contenido">

    <div class="panel">

        <h2>💳 Pagos registrados</h2>

        <div class="tabla">
            <table>
                <thead>
                    <tr>
                        <th>ID Pago</th>
                        <th>Pedido</th>
                        <th>Cliente</th>
                        <th>Método de pago</th>
                        <th>Importe</th>
                        <th>Fecha de pago</th>
                    </tr>
                </thead>

                <tbody>
                    <%
                        if (pagos != null && !pagos.isEmpty()) {
                            for (String[] p : pagos) {
                    %>
                    <tr>
                        <td><%= p[0] %></td>
                        <td>#<%= p[1] %></td>
                        <td><%= p[2] %></td>
                        <td><%= p[3] %></td>
                        <td>$<%= String.format("%.2f", Double.parseDouble(p[4])) %></td>
                        <td><%= p[5] %></td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="6" style="text-align:center; padding:25px;">
                            No hay pagos registrados.
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>

        <div class="total">
            Total de pagos: $<%= String.format("%.2f", total) %>
        </div>

        <a class="regresar"
           href="<%=request.getContextPath()%>/vistas/admin.jsp">
            ← Regresar al panel
        </a>

    </div>

</main>

<footer class="pie">
    Sistema de administración | Mi Pizzería
</footer>

</body>
</html>