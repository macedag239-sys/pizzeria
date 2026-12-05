```jsp
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.pizzeria.modelo.Inventario"%>

<%
    if (session.getAttribute("rol") == null
            || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Inventario> inventario =
            (List<Inventario>) request.getAttribute("inventario");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inventario | Mi Pizzería</title>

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

        /* ENCABEZADO */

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

        /* CONTENIDO */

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

        .barra {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 20px;
        }

        h2 {
            color: #8f2025;
            margin: 0;
            font-size: 23px;
        }

        /* BOTONES */

        .boton {
            display: inline-block;
            background: #8f2025;
            color: white;
            padding: 11px 18px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            border: none;
            cursor: pointer;
            transition: .3s;
        }

        .boton:hover {
            background: #b63b38;
            transform: translateY(-2px);
        }

        .regresar {
            display: inline-block;
            margin-top: 22px;
            background: #f8eadb;
            color: #8f2025;
            padding: 12px 20px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            transition: .3s;
        }

        .regresar:hover {
            background: #f0d8c2;
            transform: translateY(-2px);
        }

        /* TABLA */

        .tabla {
            overflow-x: auto;
            border-radius: 12px;
            border: 1px solid #eee3d5;
        }

        table {
            width: 100%;
            min-width: 850px;
            border-collapse: collapse;
        }

        th, td {
            padding: 15px;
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

        /* ACTUALIZAR CANTIDAD */

        .form-actualizar {
            display: flex;
            align-items: center;
            gap: 9px;
            flex-wrap: wrap;
        }

        input[type="number"] {
            width: 100px;
            padding: 9px 10px;
            border: 1px solid #ddc9b5;
            border-radius: 8px;
            font-size: 14px;
            outline: none;
            background: white;
            color: #30231e;
        }

        input[type="number"]:focus {
            border-color: #8f2025;
            box-shadow: 0 0 0 3px rgba(143,32,37,.10);
        }

        .mensaje {
            text-align: center;
            padding: 25px;
            color: #82766d;
        }

        /* PIE */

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

            .barra {
                align-items: stretch;
                flex-direction: column;
            }

            .barra .boton {
                text-align: center;
            }
        }
    </style>
</head>

<body>

    <header class="encabezado">
        <h1>🍕 Inventario de la Pizzería</h1>
        <p>Consulta y controla las existencias de ingredientes.</p>
    </header>

    <main class="contenido">

        <div class="panel">

            <div class="barra">
                <h2>📦 Ingredientes registrados</h2>

                <a class="boton"
                   href="<%= request.getContextPath() %>/RegistroInventarioServlet">
                    + Registrar ingrediente
                </a>
            </div>

            <div class="tabla">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Producto</th>
                            <th>Ingrediente</th>
                            <th>Cantidad</th>
                            <th>Unidad</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody>

                        <% if (inventario != null && !inventario.isEmpty()) {
                            for (Inventario inv : inventario) { %>

                        <tr>
                            <td><%= inv.getIdInventario() %></td>
                            <td><%= inv.getIdProducto() %></td>
                            <td><%= inv.getIngrediente() %></td>
                            <td><%= inv.getCantidad() %></td>
                            <td><%= inv.getUnidad() %></td>

                            <td>
                                <form class="form-actualizar"
                                      action="<%= request.getContextPath() %>/ActualizarInventarioServlet"
                                      method="post">

                                    <input type="hidden" name="idInventario"
                                           value="<%= inv.getIdInventario() %>">

                                    <input type="number" name="cantidad"
                                           min="0" step="0.01"
                                           value="<%= inv.getCantidad() %>"
                                           required>

                                    <button class="boton" type="submit">
                                        Actualizar
                                    </button>
                                </form>
                            </td>
                        </tr>

                        <%  }
                           } else { %>

                        <tr>
                            <td colspan="6" class="mensaje">
                                No hay ingredientes registrados.
                            </td>
                        </tr>

                        <% } %>

                    </tbody>
                </table>
            </div>

            <a class="regresar"
               href="<%= request.getContextPath() %>/vistas/admin.jsp">
                ← Regresar al panel
            </a>

        </div>

    </main>

    <footer class="pie">
        <strong>MI PIZZERÍA 🍕</strong>
        <p>El sabor que reúne momentos.</p>
    </footer>

</body>
</html>
```