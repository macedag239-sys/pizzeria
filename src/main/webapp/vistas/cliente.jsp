
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("usuario") == null ||
        !"cliente".equalsIgnoreCase((String)session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel del Cliente | Mi Pizzería</title>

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

        header {
            background: #8f2025;
            color: white;
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            box-shadow: 0 4px 15px rgba(0,0,0,.12);
        }

        .logo {
            font-size: 25px;
            font-weight: 800;
            letter-spacing: 1px;
        }

        .logo span {
            color: #ffd27d;
        }

        .usuario {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .cerrar {
            background: #a93437;
            color: white;
            text-decoration: none;
            padding: 11px 19px;
            border-radius: 25px;
            font-weight: bold;
            transition: .3s;
        }

        .cerrar:hover {
            background: #c84a43;
            transform: translateY(-2px);
        }

        .portada {
            min-height: 390px;
            background:
                linear-gradient(90deg, rgba(35,18,13,.88), rgba(35,18,13,.35)),
                url("https://images.unsplash.com/photo-1513104890138-7c749659a591?w=1600")
                center/cover;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 50px 20px;
            color: white;
        }

        .contenido {
            max-width: 750px;
        }

        .etiqueta {
            color: #ffd27d;
            font-size: 13px;
            font-weight: bold;
            letter-spacing: 3px;
            text-transform: uppercase;
        }

        h1 {
            font-size: clamp(34px, 5vw, 55px);
            margin: 18px 0;
            line-height: 1.15;
        }

        .portada p {
            font-size: 18px;
            line-height: 1.7;
            color: #f5e9dd;
        }

        .bienvenida {
            padding: 55px 20px 70px;
            text-align: center;
        }

        .bienvenida h2 {
            color: #8f2025;
            font-size: 30px;
            margin-bottom: 12px;
        }

        .bienvenida p {
            color: #82766d;
            font-size: 16px;
        }

        .mensaje {
            max-width: 550px;
            margin: 25px auto;
            background: #d4edda;
            color: #155724;
            padding: 16px 20px;
            border-radius: 12px;
            border: 1px solid #b8dfc1;
            font-weight: bold;
        }

        .tarjeta {
            max-width: 650px;
            margin: 35px auto 0;
            background: white;
            padding: 35px 25px;
            border-radius: 20px;
            box-shadow: 0 8px 30px rgba(50,30,15,.08);
            border: 1px solid #f0e8dd;
        }

        .icono {
            font-size: 55px;
            margin-bottom: 10px;
        }

        .tarjeta h3 {
            color: #8f2025;
            font-size: 24px;
            margin: 10px 0;
        }

        .boton {
            display: inline-block;
            background: #8f2025;
            color: white;
            padding: 15px 35px;
            border-radius: 30px;
            text-decoration: none;
            margin-top: 20px;
            font-weight: bold;
            transition: .3s;
        }

        .boton:hover {
            background: #b63b38;
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(143,32,37,.2);
        }

        footer {
            background: #30231e;
            color: #e9d9c7;
            text-align: center;
            padding: 25px;
        }

        footer strong {
            color: #ffd27d;
        }

        @media(max-width:600px) {
            header {
                padding: 18px;
            }

            .usuario {
                flex-wrap: wrap;
            }

            .portada {
                min-height: 330px;
            }
        }
    </style>
</head>

<body>

<header>
    <div class="logo">🍕 MI <span>PIZZERÍA</span></div>

    <div class="usuario">
        <span>
            Hola, <strong><%= session.getAttribute("nombreUsuario") %></strong>
        </span>

        <a class="cerrar"
           href="${pageContext.request.contextPath}/CerrarSesionServlet">
            Cerrar sesión
        </a>
    </div>
</header>

<section class="portada">
    <div class="contenido">
        <div class="etiqueta">El sabor que disfrutas</div>

        <h1>¡Bienvenido a nuestra pizzería!</h1>

        <p>
            Disfruta de nuestras deliciosas pizzas,
            encuentra tu favorita y realiza tu pedido.
        </p>
    </div>
</section>

<main class="bienvenida">

    <h2>¡Qué gusto tenerte aquí!</h2>

    <p>
        Explora nuestro menú y disfruta de una experiencia deliciosa.
    </p>

    <%
        if ("exitoso".equals(request.getParameter("pedido"))) {
    %>
        <div class="mensaje">
            ✓ ¡Tu pedido se registró correctamente!
        </div>
    <%
        }
    %>

    <div class="tarjeta">

        <div class="icono">🍕</div>

        <h3>¿Qué se te antoja hoy?</h3>

        <p>
            Tenemos diferentes variedades y tamaños
            para que disfrutes tu pizza favorita.
        </p>

        <a class="boton"
           href="<%=request.getContextPath()%>/MenuServlet">
            Ver nuestro menú →
        </a>

    </div>

</main>

<footer>
    <strong>MI PIZZERÍA 🍕</strong>
    <p>El sabor que reúne momentos.</p>
    © 2026 Todos los derechos reservados.
</footer>

</body>
</html>
