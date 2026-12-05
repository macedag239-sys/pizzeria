<%@page import="java.util.List"%>

<%
    if (!"admin".equalsIgnoreCase((String)session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Double ventasDato = (Double)request.getAttribute("totalVentas");
    Integer pedidosDato = (Integer)request.getAttribute("totalPedidos");
    Integer clientesDato = (Integer)request.getAttribute("totalClientes");

    double ventas = ventasDato != null ? ventasDato : 0;
    int pedidos = pedidosDato != null ? pedidosDato : 0;
    int clientes = clientesDato != null ? clientesDato : 0;

    List<String[]> estados = (List<String[]>)request.getAttribute("estados");
    List<String[]> metodos = (List<String[]>)request.getAttribute("metodos");
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Reportes | Mi Pizzería</title>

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

.tarjetas {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 22px;
}

.tarjeta {
    background: #fffdf9;
    padding: 27px;
    border-radius: 17px;
    box-shadow: 0 7px 25px rgba(50,30,15,.07);
    border: 1px solid #eee3d5;
    border-top: 5px solid #b18443;
    transition: .3s;
}

.tarjeta:hover {
    transform: translateY(-4px);
    box-shadow: 0 10px 28px rgba(50,30,15,.12);
}

.tarjeta h3 {
    color: #8f2025;
    margin: 0 0 15px;
    font-size: 17px;
}

.numero {
    font-size: 28px;
    font-weight: bold;
    color: #8f2025;
}

.panel {
    background: #fffdf9;
    margin-top: 30px;
    padding: 30px;
    border-radius: 18px;
    box-shadow: 0 7px 25px rgba(50,30,15,.07);
    border: 1px solid #eee3d5;
}

.panel h2 {
    color: #8f2025;
    margin: 0 0 22px;
    font-size: 22px;
}

.tabla {
    overflow-x: auto;
    border-radius: 12px;
    border: 1px solid #eee3d5;
    margin-bottom: 25px;
}

table {
    width: 100%;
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

.sin-datos {
    text-align: center;
    padding: 22px;
    color: #9b8c7e;
}

.regresar {
    display: inline-block;
    margin-top: 30px;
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

@media(max-width:800px) {
    .tarjetas {
        grid-template-columns: 1fr;
    }

    .panel {
        padding: 20px;
    }
}
</style>
</head>

<body>

<header class="encabezado">
    <h1> Reportes generales</h1>
    <p>Consulta las estadísticas y el resumen de la pizzería.</p>
</header>

<main class="contenido">

    <section class="tarjetas">

        <div class="tarjeta">
            <h3>Total de ventas</h3>
            <div class="numero">
                $<%= String.format("%.2f", ventas) %>
            </div>
        </div>

        <div class="tarjeta">
            <h3> Total de pedidos</h3>
            <div class="numero">
                <%= pedidos %>
            </div>
        </div>

        <div class="tarjeta">
            <h3>Total de clientes</h3>
            <div class="numero">
                <%= clientes %>
            </div>
        </div>

    </section>

    <section class="panel">

        <h2> Pedidos por estado</h2>

        <div class="tabla">
            <table>
                <thead>
                    <tr>
                        <th>Estado del pedido</th>
                        <th>Cantidad</th>
                    </tr>
                </thead>

                <tbody>
                    <%
                        if (estados != null && !estados.isEmpty()) {
                            for (String[] e : estados) {
                    %>
                    <tr>
                        <td><%= e[0] %></td>
                        <td><%= e[1] %></td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="2" class="sin-datos">
                            No hay información de pedidos.
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>

        <h2>? Métodos de pago</h2>

        <div class="tabla">
            <table>
                <thead>
                    <tr>
                        <th>Método de pago</th>
                        <th>Cantidad de pagos</th>
                    </tr>
                </thead>

                <tbody>
                    <%
                        if (metodos != null && !metodos.isEmpty()) {
                            for (String[] m : metodos) {
                    %>
                    <tr>
                        <td><%= m[0] %></td>
                        <td><%= m[1] %></td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="2" class="sin-datos">
                            No hay información de métodos de pago.
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>

        <a class="regresar"
           href="<%=request.getContextPath()%>/vistas/admin.jsp">
            ? Regresar al panel
        </a>

    </section>

</main>

<footer class="pie">
    Sistema de administración | Mi Pizzería
</footer>

</body>
</html>