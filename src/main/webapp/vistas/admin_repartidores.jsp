
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.pizzeria.modelo.Repartidor"%>

<%
    if (session.getAttribute("rol") == null
            || !"admin".equalsIgnoreCase((String)session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Repartidor> repartidores =
            (List<Repartidor>) request.getAttribute("repartidores");

    String mensaje = request.getParameter("mensaje");
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Repartidores | Mi Pizzería</title>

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
            font-size: 14px;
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
            margin-top: 25px;
        }

        .regresar:hover {
            background: #f0d8c2;
            transform: translateY(-2px);
        }

        .eliminar {
            background: #a93437;
            color: white;
            padding: 8px 15px;
        }

        .eliminar:hover {
            background: #68171c;
        }

        .mensaje {
            padding: 14px 17px;
            border-radius: 10px;
            margin-bottom: 20px;
        }

        .exito {
            background: #e8f5e9;
            color: #28643b;
            border: 1px solid #c8e6c9;
        }

        .error {
            background: #ffebee;
            color: #a32626;
            border: 1px solid #f5c6cb;
        }

        .formulario {
            background: #faf3e9;
            border: 1px solid #eee3d5;
            border-radius: 14px;
            padding: 23px;
            margin-bottom: 30px;
        }

        .formulario h3 {
            color: #8f2025;
            margin-top: 0;
        }

        .campos {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .campo label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            color: #68171c;
        }

        .campo input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddcabb;
            border-radius: 9px;
            font-size: 15px;
            outline: none;
        }

        .campo input:focus {
            border-color: #8f2025;
            box-shadow: 0 0 5px rgba(143,32,37,.2);
        }

        .formulario button {
            margin-top: 20px;
        }

        .tabla {
            overflow-x: auto;
            border-radius: 12px;
            border: 1px solid #eee3d5;
        }

        table {
            width: 100%;
            min-width: 600px;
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

            .campos {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>

<header class="encabezado">
    <h1>🍕 Administración de repartidores</h1>
    <p>Registra y administra al personal encargado de las entregas.</p>
</header>

<main class="contenido">

    <div class="panel">

        <div class="barra">
            <h2>🛵 Repartidores registrados</h2>
        </div>

        <% if ("registrado".equals(mensaje)) { %>
            <div class="mensaje exito">
                ¡Repartidor registrado correctamente!
            </div>
        <% } else if ("eliminado".equals(mensaje)) { %>
            <div class="mensaje exito">
                ¡Repartidor eliminado correctamente!
            </div>
        <% } else if ("error".equals(mensaje)) { %>
            <div class="mensaje error">
                No se pudo realizar la operación. Verifica los datos o si el usuario ya existe.
            </div>
        <% } %>

        <div class="formulario">

            <h3>➕ Registrar nuevo repartidor</h3>

            <form action="<%=request.getContextPath()%>/RepartidoresServlet"
                  method="POST">

                <input type="hidden" name="accion" value="registrar">

                <div class="campos">

                    <div class="campo">
                        <label>Nombre de usuario</label>
                        <input type="text"
                               name="usuario"
                               maxlength="50"
                               placeholder="Ej. repartidor01"
                               required>
                    </div>

                    <div class="campo">
                        <label>Contraseña</label>
                        <input type="password"
                               name="contrasena"
                               placeholder="Escribe una contraseña"
                               required>
                    </div>

                </div>

                <button type="submit" class="boton registrar">
                    Registrar repartidor
                </button>

            </form>

        </div>

        <div class="barra">
            <h2>👥 Lista de repartidores</h2>
        </div>

        <div class="tabla">

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nombre de usuario</th>
                        <th>Rol</th>
                        <th>Acciones</th>
                    </tr>
                </thead>

                <tbody>

                    <%
                        if (repartidores != null && !repartidores.isEmpty()) {
                            for (Repartidor r : repartidores) {
                    %>

                    <tr>
                        <td><%=r.getIdUsuario()%></td>

                        <td><%=r.getNombreUsuario()%></td>

                        <td>
                            <span class="rol">Repartidor</span>
                        </td>

                        <td>
                            <form action="<%=request.getContextPath()%>/RepartidoresServlet"
                                  method="POST"
                                  onsubmit="return confirm('¿Seguro que deseas eliminar este repartidor?');">

                                <input type="hidden" name="accion" value="eliminar">

                                <input type="hidden"
                                       name="idUsuario"
                                       value="<%=r.getIdUsuario()%>">

                                <button type="submit" class="boton eliminar">
                                    Eliminar
                                </button>

                            </form>
                        </td>
                    </tr>

                    <%
                            }
                        } else {
                    %>

                    <tr>
                        <td colspan="4" class="sin-registros">
                            No hay repartidores registrados.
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
