```jsp
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Iniciar sesión | Mi Pizzería</title>

    <style>
        * {
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 25px;
            background:
                linear-gradient(rgba(35, 18, 13, .78), rgba(35, 18, 13, .78)),
                url("https://images.unsplash.com/photo-1513104890138-7c749659a591?w=1600")
                center/cover no-repeat;
        }

        .contenedor {
            width: 100%;
            max-width: 420px;
            padding: 42px 38px;
            background: #fffaf3;
            border-radius: 22px;
            box-shadow: 0 15px 45px rgba(0,0,0,.35);
            text-align: center;
            border: 1px solid rgba(255,255,255,.5);
        }

        .logo {
            font-size: 55px;
            margin-bottom: 5px;
        }

        h1 {
            color: #8f2025;
            font-size: 30px;
            margin: 5px 0;
            font-weight: 800;
        }

        .subtitulo {
            color: #82766d;
            font-size: 15px;
            margin: 10px 0 30px;
        }

        .campo {
            text-align: left;
            margin-bottom: 20px;
        }

        .campo label {
            display: block;
            color: #49352e;
            font-weight: 700;
            font-size: 14px;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 14px 16px;
            border: 1px solid #e3d7c9;
            border-radius: 10px;
            font-size: 15px;
            background: white;
            outline: none;
            transition: .3s;
        }

        input:focus {
            border-color: #8f2025;
            box-shadow: 0 0 0 3px rgba(143,32,37,.12);
        }

        button {
            width: 100%;
            padding: 15px;
            margin-top: 8px;
            background: #8f2025;
            color: white;
            border: none;
            border-radius: 30px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: .3s;
        }

        button:hover {
            background: #b63b38;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(143,32,37,.2);
        }

        .error {
            color: #a51d25;
            background: #fde8e8;
            border: 1px solid #f5c2c2;
            padding: 12px;
            border-radius: 9px;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .pie {
            color: #9b8c7e;
            font-size: 12px;
            margin-top: 28px;
        }

        .pie strong {
            color: #8f2025;
        }

        @media(max-width: 480px) {
            .contenedor {
                padding: 35px 25px;
            }
        }
    </style>
</head>

<body>

    <div class="contenedor">

        <div class="logo">🍕</div>

        <h1>MI PIZZERÍA</h1>

        <p class="subtitulo">
            ¡Bienvenido! Inicia sesión para continuar.
        </p>

        <% if ("1".equals(request.getParameter("error"))) { %>
            <div class="error">
                ⚠ Usuario o contraseña incorrectos.
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/LoginServlet"
              method="POST">

            <div class="campo">
                <label>Nombre de usuario</label>
                <input type="text"
                       name="usuario"
                       placeholder="Ingresa tu usuario"
                       required>
            </div>

            <div class="campo">
                <label>Contraseña</label>
                <input type="password"
                       name="contrasena"
                       placeholder="Ingresa tu contraseña"
                       required>
            </div>

            <button type="submit">
                Iniciar sesión →
            </button>

        </form>

        <div class="pie">
            <strong>MI PIZZERÍA 🍕</strong>
            <p>El sabor que reúne momentos.</p>
            © 2026 Todos los derechos reservados.
        </div>

    </div>

</body>
</html>
```