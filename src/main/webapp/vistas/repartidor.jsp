
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>

<%
    if (session.getAttribute("rol") == null ||
        !"repartidor".equalsIgnoreCase(
            (String)session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/vistas/login.jsp");
        return;
    }

    String nombre = (String)session.getAttribute("nombreUsuario");

    List<String[]> pedidos =
        (List<String[]>)request.getAttribute("pedidos");

    String mensaje = request.getParameter("mensaje");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel del Repartidor</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #faf6ef;
            color: #30231e;
        }

        header {
            background: linear-gradient(120deg, #68171c, #8f2025, #a93437);
            color: white;
            padding: 30px;
            text-align: center;
        }

        .contenedor {
            max-width: 1100px;
            margin: 40px auto;
            padding: 30px;
            background: #fffdf9;
            border-radius: 18px;
            box-shadow: 0 4px 15px #00000015;
        }

        .tarjeta {
            background: #f8eadb;
            padding: 25px;
            border-radius: 15px;
            margin-top: 25px;
            text-align: center;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }

        th {
            background: #68171c;
            color: white;
            padding: 14px;
        }

        td {
            padding: 13px;
            text-align: center;
            border-bottom: 1px solid #ead9c9;
        }

        tr:nth-child(even) {
            background: #faf6ef;
        }

        .boton {
            display: inline-block;
            background: #8f2025;
            color: white;
            padding: 10px 18px;
            border-radius: 25px;
            text-decoration: none;
            border: none;
            cursor: pointer;
            font-weight: bold;
        }

        .boton:hover {
            background: #68171c;
        }

        .boton-verde {
            background: #477a4b;
        }

        .boton-verde:hover {
            background: #315a35;
        }

        .boton-salir {
            margin-top: 30px;
        }

        .mensaje {
            text-align: center;
            padding: 12px;
            border-radius: 10px;
            margin-top: 15px;
            background: #e5f3e5;
            color: #315a35;
        }

        .vacio {
            text-align: center;
            padding: 30px;
            color: #806b5b;
        }

        .estado {
            font-weight: bold;
        }

        .acciones form {
            display: inline-block;
            margin: 3px;
        }

        .tabla-contenedor {
            overflow-x: auto;
        }
    </style>
</head>

<body>

<header>
    <h1>Panel del Repartidor</h1>
    <p>Bienvenido, <%= nombre %></p>
</header>

<div class="contenedor">

    <h2>¡Hola, repartidor!</h2>

    <div class="tarjeta">
        <h2>Mis pedidos</h2>
        <p>Aquí puedes consultar los pedidos que te asignó el administrador.</p>
    </div>

    <% if ("actualizado".equals(mensaje)) { %>
        <div class="mensaje">
            ¡El estado del pedido se actualizó correctamente!
        </div>
    <% } else if ("error".equals(mensaje)) { %>
        <div class="mensaje" style="background:#f8dddd;color:#8f2025;">
            No se pudo actualizar el pedido.
        </div>
    <% } %>

    <div class="tabla-contenedor">

        <table>
            <thead>
                <tr>
                    <th>Pedido</th>
                    <th>Cliente</th>
                    <th>Fecha</th>
                    <th>Total</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>
            </thead>

            <tbody>

            <% if (pedidos != null && !pedidos.isEmpty()) { %>

                <% for (String[] p : pedidos) { %>

                    <tr>
                        <td>#<%= p[0] %></td>
                        <td><%= p[1] %></td>
                        <td><%= p[2] %></td>
                        <td>$<%= p[3] %></td>
                        <td class="estado"><%= p[4] %></td>

                        <td class="acciones">

                            <% if (!"Entregado".equals(p[4])) { %>

                                <% if (!"En camino".equals(p[4])) { %>

                                    <form action="<%=request.getContextPath()%>/RepartidorServlet"
                                          method="post">

                                        <input type="hidden"
                                               name="idPedido"
                                               value="<%= p[0] %>">

                                        <input type="hidden"
                                               name="estado"
                                               value="En camino">

                                        <button type="submit" class="boton">
                                            En camino
                                        </button>
                                    </form>

                                <% } %>

                                <form action="<%=request.getContextPath()%>/RepartidorServlet"
                                      method="post">

                                    <input type="hidden"
                                           name="idPedido"
                                           value="<%= p[0] %>">

                                    <input type="hidden"
                                           name="estado"
                                           value="Entregado">

                                    <button type="submit"
                                            class="boton boton-verde">
                                        Entregado
                                    </button>
                                </form>

                            <% } else { %>

                                <strong>Pedido finalizado</strong>

                            <% } %>

                        </td>
                    </tr>

                <% } %>

            <% } else { %>

                <tr>
                    <td colspan="6" class="vacio">
                        Todavía no tienes pedidos asignados.
                    </td>
                </tr>

            <% } %>

            </tbody>
        </table>

    </div>

    <div style="text-align:center;">
        <a class="boton boton-salir"
           href="<%=request.getContextPath()%>/CerrarSesionServlet">
            Cerrar sesión
        </a>
    </div>

</div>

</body>
</html>
