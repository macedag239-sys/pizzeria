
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
<title>Registrar producto</title>

<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #eef3f9;
    padding: 30px;
}

.contenedor {
    background: white;
    max-width: 480px;
    margin: 35px auto;
    padding: 30px;
    border-radius: 14px;
    box-shadow: 0 5px 20px rgba(0,0,0,.09);
}

h2 {
    color: #174574;
    text-align: center;
}

label {
    display: block;
    margin-top: 16px;
    font-weight: bold;
}

input, textarea {
    width: 100%;
    padding: 12px;
    margin-top: 7px;
    border: 1px solid #ccd6e2;
    border-radius: 7px;
    box-sizing: border-box;
}

textarea {
    resize: vertical;
}

button {
    width: 100%;
    background: #1479d0;
    color: white;
    padding: 13px;
    border: none;
    border-radius: 7px;
    margin-top: 25px;
    cursor: pointer;
    font-size: 16px;
}

.volver {
    display: block;
    text-align: center;
    margin-top: 20px;
    color: #174574;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="contenedor">

    <h2>🍕 Registrar producto</h2>

    <form action="<%= request.getContextPath() %>/GuardarProductoServlet"
          method="POST">

        <label>Nombre de la pizza:</label>
        <input type="text" name="nombre" required maxlength="100">

        <label>Tamaño:</label>
        <input type="text" name="tamano"
               placeholder="Chica, mediana o grande">

        <label>Precio:</label>
        <input type="number" name="precio"
               step="0.01" min="0.01" required>

        <label>Descripción:</label>
        <textarea name="descripcion" rows="4"></textarea>

        <button type="submit">Guardar producto</button>

    </form>

    <a class="volver"
       href="<%= request.getContextPath() %>/AdminProductosServlet">
        ← Regresar a productos
    </a>

</div>

</body>
</html>
