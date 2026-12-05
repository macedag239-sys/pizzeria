
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("rol") == null
            || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registrar usuario</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eaf2ff;
            margin: 0;
            padding: 40px;
        }

        .contenedor {
            background: white;
            width: 400px;
            margin: 40px auto;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            color: #174ea6;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input, select {
            width: 100%;
            padding: 11px;
            margin-top: 7px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 25px;
            background: #1685e5;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background: #0865b5;
        }

        .regresar {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #174ea6;
            text-decoration: none;
        }
    </style>
</head>

<body>

    <div class="contenedor">

        <h2>Registrar nuevo usuario</h2>

        <form action="<%= request.getContextPath() %>/RegistroUsuarioServlet"
              method="POST">

            <label>Nombre de usuario:</label>
            <input type="text" name="nombreUsuario"
                   required maxlength="50">

            <label>Contraseña:</label>
            <input type="password" name="contrasena"
                   required maxlength="100">

            <label>Tipo de usuario:</label>
            <select name="rol" required>
                <option value="">Selecciona un rol</option>
                <option value="cliente">Cliente</option>
                <option value="cajero">Cajero</option>
            </select>

            <button type="submit">Registrar usuario</button>

        </form>

        <a class="regresar"
           href="<%= request.getContextPath() %>/UsuariosServlet">
            Regresar a usuarios
        </a>

    </div>

</body>
</html>
