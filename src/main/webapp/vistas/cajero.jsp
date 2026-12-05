
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("usuario") == null ||
        !"cajero".equalsIgnoreCase((String)session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel del Cajero</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f2f2f2;
        }
        header {
            background: #333;
            color: white;
            padding: 22px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        main {
            text-align: center;
            padding: 70px 20px;
        }
        h1 { color: #b22222; }
        .boton {
            display: inline-block;
            background: #b22222;
            color: white;
            padding: 15px 30px;
            border-radius: 8px;
            text-decoration: none;
            margin-top: 20px;
        }
    </style>
</head>
<body>

<header>
    <h2>🍕 Administración de Pizzería</h2>
    <span>Cajero: <%= session.getAttribute("nombreUsuario") %></span>
</header>

<main>
    <h1>Panel del Cajero</h1>
    <p>Bienvenido. Desde aquí podrás administrar los pedidos.</p>
    
</main>
<a href="${pageContext.request.contextPath}/PedidosCajeroServlet"
   style="display:inline-block;
          background:#b22222;
          color:white;
          padding:12px 20px;
          border-radius:8px;
          text-decoration:none;">
    Consultar pedidos
    
    <a href="${pageContext.request.contextPath}/HistorialPagosServlet"
   class="boton">
    Historial de pagos
</a>
</a>
</body>
</html>
