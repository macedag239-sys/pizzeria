<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.pizzeria.modelo.Usuario"%>

<%
    if (session.getAttribute("rol") == null
            || !"admin".equalsIgnoreCase((String)session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Usuario> usuarios =
            (List<Usuario>) request.getAttribute("usuarios");

    String registro = request.getParameter("registro");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Usuarios | Mi Pizzería</title>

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
            max-width: 1100px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .panel {
            background: #fffdf9;
            padding: 32px;
            border-radius: 18px;
            box-shadow: 0 7px 25px rgba(50,30,15,.07);
            border: 1px solid #eee3d5;
        }

        .barra {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 25px;
        }

        .barra h2 {
            margin: 0;
            color: #8f2025;
            font-size: 23px;
        }

        .boton {
            display: inline-block;
            padding: 12px 20px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            transition: .3s;
            border: none;
            cursor: pointer;
        }

        .registrar {
            background: #8f2025;
            color: white;
        }

        .registrar:hover {
            background: #b63b38;
            transform: translateY(-2px);
        }

        .regresar {
            background: #f8eadb;
            color: #8f2025;
        }

        .regresar:hover {
            background: #f0d8c2;
            transform: translateY(-2px);
        }

        .mensaje {
            padding: 14px 17px;
            border-radius: 10px;
            margin-bottom: 20px;
            background: #e8f5e9;
            color: #28643b;
            border: 1px solid #c8e6c9;
        }

        .tabla {
            overflow-x: auto;
            border-radius: 12px;
            border: 1px solid #eee3d5;
        }

        table {
            width: 100%;
            min-width: 550px;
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

        .rol {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 15px;
            background: #f8eadb;
            color: #8f2025;
            font-weight: bold;
            font-size: 13px;
        }

        .sin-registros {
            text-align: center;
            padding: 25px;
            color: #9b8c7e;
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
    <h1>🍕 Administración de usuarios</h1>
    <p>Consulta y administra los usuarios registrados en la pizzería.</p>
</header>

<main class="contenido">

    <div class="panel">

        <div class="barra">
            <h2>👥 Usuarios registrados</h2>

            <a class="boton registrar"
               href="<%=request.getContextPath()%>/vistas/registro.jsp">
                + Registrar usuario
            </a>
        </div>

        <% if ("exitoso".equals(registro)) { %>
            <div class="mensaje">
                ¡Usuario registrado correctamente!
            </div>
        <% } %>

        <div class="tabla">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nombre de usuario</th>
                        <th>Rol</th>
                    </tr>
                </thead>

                <tbody>
                    <%
                        if (usuarios != null && !usuarios.isEmpty()) {
                            for (Usuario u : usuarios) {
                    %>
                    <tr>
                        <td><%= u.getIdUsuario() %></td>
                        <td><%= u.getNombreUsuario() %></td>
                        <td>
                            <span class="rol">
                                <%= u.getRol() %>
                            </span>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="3" class="sin-registros">
                            No hay usuarios registrados.
                        </td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>

        <a class="boton regresar"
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