<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("rol") == null
            || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String nombre = (String) session.getAttribute("nombreUsuario");
    if (nombre == null) {
        nombre = "Administrador";
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Panel de administración | Mi Pizzería</title>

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
            padding: 25px 6%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 18px;
            box-shadow: 0 5px 18px rgba(50,20,15,.18);
        }

        .marca {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .logo {
            background: #fffaf3;
            color: #8f2025;
            width: 60px;
            height: 60px;
            border-radius: 18px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 34px;
        }

        .marca h1 {
            margin: 0;
            font-size: 27px;
            letter-spacing: 1px;
        }

        .marca p {
            margin: 5px 0 0;
            color: #f5d9c5;
            font-size: 14px;
        }

        .cerrar {
            background: #fffaf3;
            color: #8f2025;
            text-decoration: none;
            padding: 12px 22px;
            border-radius: 25px;
            font-weight: bold;
            transition: .3s;
        }

        .cerrar:hover {
            background: #ffd27d;
            transform: translateY(-2px);
        }

        /* CONTENIDO */

        .contenido {
            max-width: 1200px;
            margin: 45px auto;
            padding: 0 25px;
        }

        .bienvenida {
            background:
                linear-gradient(90deg, rgba(48,25,18,.88), rgba(48,25,18,.45)),
                url("https://images.unsplash.com/photo-1513104890138-7c749659a591?w=1400")
                center/cover;
            border-radius: 20px;
            padding: 40px;
            color: white;
            margin-bottom: 38px;
            box-shadow: 0 8px 22px rgba(50,30,15,.13);
        }

        .bienvenida h2 {
            font-size: 30px;
            margin: 0 0 10px;
        }

        .bienvenida p {
            color: #f5e9dd;
            margin: 0;
            font-size: 16px;
            line-height: 1.6;
        }

        .titulo-seccion {
            color: #8f2025;
            font-size: 25px;
            margin-bottom: 22px;
        }

        /* LAS SEIS TARJETAS */

        .grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 23px;
        }

        .tarjeta {
            display: block;
            background: #fffdf9;
            border-radius: 18px;
            padding: 28px 24px;
            text-decoration: none;
            color: #30231e;
            box-shadow: 0 6px 20px rgba(50,30,15,.07);
            transition: .3s;
            border: 1px solid #eee3d5;
            position: relative;
            overflow: hidden;
        }

        .tarjeta::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: #8f2025;
        }

        .tarjeta:hover {
            transform: translateY(-7px);
            box-shadow: 0 12px 28px rgba(80,30,20,.13);
            border-color: #e7c6a5;
        }

        .icono {
            width: 62px;
            height: 62px;
            border-radius: 17px;
            background: #f8eadb;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 32px;
            margin-bottom: 20px;
        }

        .tarjeta h3 {
            margin: 0 0 10px;
            color: #8f2025;
            font-size: 20px;
        }

        .tarjeta p {
            color: #82766d;
            font-size: 14px;
            line-height: 1.6;
            margin: 0;
        }

        .flecha {
            display: block;
            text-align: right;
            color: #b18443;
            font-size: 27px;
            margin-top: 15px;
            font-weight: bold;
        }

        /* PIE DE PÁGINA */

        .pie {
            text-align: center;
            color: #9b8c7e;
            padding: 30px 15px;
            font-size: 13px;
            margin-top: 35px;
            border-top: 1px solid #eee3d5;
        }

        .pie strong {
            color: #8f2025;
        }

        /* RESPONSIVE */

        @media(max-width: 850px) {
            .grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media(max-width: 550px) {
            .grid {
                grid-template-columns: 1fr;
            }

            .encabezado {
                padding: 22px;
            }

            .bienvenida {
                padding: 30px 23px;
            }

            .bienvenida h2 {
                font-size: 25px;
            }
        }
    </style>
</head>

<body>

    <!-- ENCABEZADO -->
    <header class="encabezado">

        <div class="marca">
            <div class="logo">🍕</div>

            <div>
                <h1>MI PIZZERÍA</h1>
                <p>Panel de administración</p>
            </div>
        </div>

        <a class="cerrar"
           href="<%= request.getContextPath() %>/CerrarSesionServlet">
            Cerrar sesión ↗
        </a>

    </header>

    <!-- CONTENIDO PRINCIPAL -->
    <main class="contenido">

        <div class="bienvenida">
            <h2>¡Bienvenido, <%= nombre %>! 🍕</h2>

            <p>
                Administra tu pizzería, supervisa los pedidos
                y mantén todo funcionando correctamente.
            </p>
        </div>

        <h2 class="titulo-seccion">Panel de control</h2>

        <div class="grid">

            <!-- 1. USUARIOS -->
            <a class="tarjeta"
               href="<%= request.getContextPath() %>/UsuariosServlet">

                <div class="icono">👥</div>

                <h3>Usuarios</h3>

                <p>
                    Consulta y registra las cuentas de clientes y cajeros.
                </p>

                <span class="flecha">→</span>
            </a>

            <!-- 2. PRODUCTOS -->
            <a class="tarjeta"
               href="<%= request.getContextPath() %>/AdminProductosServlet">

                <div class="icono">🍕</div>

                <h3>Productos</h3>

                <p>
                    Administra el menú, tamaños, precios y productos.
                </p>

                <span class="flecha">→</span>
            </a>

            <!-- 3. PEDIDOS -->
            <a class="tarjeta"
               href="<%= request.getContextPath() %>/AdminPedidosServlet">

                <div class="icono">📦</div>

                <h3>Pedidos</h3>

                <p>
                    Consulta y supervisa los pedidos realizados.
                </p>

                <span class="flecha">→</span>
            </a>

            <!-- 4. INVENTARIO -->
            <a class="tarjeta"
               href="<%= request.getContextPath() %>/InventarioServlet">

                <div class="icono">🥫</div>

                <h3>Inventario</h3>

                <p>
                    Controla los ingredientes y las existencias.
                </p>

                <span class="flecha">→</span>
            </a>

            <!-- 5. PAGOS -->
            <a class="tarjeta"
               href="<%= request.getContextPath() %>/AdminPagosServlet">

                <div class="icono">💳</div>

                <h3>Pagos</h3>

                <p>
                    Consulta los pagos y movimientos registrados.
                </p>

                <span class="flecha">→</span>
            </a>

            <!-- 6. REPORTES -->
            <a class="tarjeta"
               href="<%= request.getContextPath() %>/ReportesServlet">

                <div class="icono">📈</div>

                <h3>Reportes</h3>

                <p>
                    Visualiza información y resultados del negocio.
                </p>

                <span class="flecha">→</span>
            </a>

        </div>

    </main>

    <!-- PIE DE PÁGINA -->
    <footer class="pie">
        <strong>MI PIZZERÍA 🍕</strong>
        <p>El sabor que reúne momentos.</p>
        © 2026 Todos los derechos reservados.
    </footer>

</body>
</html>
```