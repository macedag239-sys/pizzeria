
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>

<%
    if (!"admin".equalsIgnoreCase((String)session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    List<String[]> productos = (List<String[]>)request.getAttribute("productos");
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Registrar ingrediente</title>
<style>
body{font-family:Arial;background:#eef3f9;margin:0;color:#263445}
.contenedor{max-width:500px;margin:50px auto;background:white;padding:30px;border-radius:15px}
h2{color:#174574}
label{display:block;margin-top:15px;font-weight:bold}
input,select{width:100%;padding:11px;margin-top:7px;border:1px solid #ccd6e2;border-radius:7px;box-sizing:border-box}
button{margin-top:22px;background:#1676c5;color:white;padding:12px;border:0;border-radius:8px;cursor:pointer;width:100%}
a{display:block;margin-top:20px;color:#1676c5;text-decoration:none}
</style>
</head>
<body>
<div class="contenedor">
<h2>Registrar ingrediente</h2>

<form method="post" action="<%=request.getContextPath()%>/RegistroInventarioServlet">

<label>Producto</label>
<select name="idProducto" required>
<option value="">Selecciona un producto</option>
<% if(productos != null) {
for(String[] p : productos) { %>
<option value="<%=p[0]%>"><%=p[1]%></option>
<% }} %>
</select>

<label>Ingrediente</label>
<input type="text" name="ingrediente" required>

<label>Cantidad</label>
<input type="number" name="cantidad" min="0" step="0.01" required>

<label>Unidad</label>
<select name="unidad" required>
<option value="">Selecciona unidad</option>
<option value="kg">Kilogramos</option>
<option value="g">Gramos</option>
<option value="litros">Litros</option>
<option value="ml">Mililitros</option>
<option value="piezas">Piezas</option>
</select>

<button type="submit">Guardar ingrediente</button>
</form>

<a href="<%=request.getContextPath()%>/InventarioServlet">← Regresar al inventario</a>
</div>
</body>
</html>
