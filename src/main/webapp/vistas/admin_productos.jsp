<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.pizzeria.modelo.Producto"%>

<%
    if (session.getAttribute("rol") == null
            || !"admin".equals(session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Producto> productos =
            (List<Producto>) request.getAttribute("productos");
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Administrar productos | Mi Pizzería</title>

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

header {
    background: linear-gradient(120deg, #68171c, #8f2025, #a93437);
    color: white;
    padding: 28px 6%;
    box-shadow: 0 5px 18px rgba(50,20,15,.15);
}

header h1 {
    margin: 0;
    font-size: 28px;
}

header p {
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
    gap: 15px;
    flex-wrap: wrap;
    margin-bottom: 25px;
}

h2 {
    color: #8f2025;
    margin: 0;
    font-size: 23px;
}

/* BOTONES */

.boton {
    display: inline-block;
    padding: 12px 20px;
    border-radius: 25px;
    text-decoration: none;
    font-weight: bold;
    border: none;
    cursor: pointer;
    transition: .3s;
}

.nuevo {
    background: #8f2025;
    color: white;
}

.nuevo:hover {
    background: #b63b38;
    transform: translateY(-2px);
}

.volver {
    background: #f8eadb;
    color: #8f2025;
}

.volver:hover {
    background: #f0d8c2;
    transform: translateY(-2px);
}

/* MENSAJES */

.mensaje {
    padding: 13px 17px;
    border-radius: 10px;
    margin-top: 15px;
    font-weight: bold;
}

.exito {
    background: #e1f6e9;
    color: #18733b;
}

.error {
    background: #fde7e7;
    color: #a52a2a;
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

th {
    background: #8f2025;
    color: white;
    padding: 16px;
    text-align: left;
    font-size: 14px;
}

td {
    padding: 14px 16px;
    border-bottom: 1px solid #eee3d5;
}

tbody tr:nth-child(even) {
    background: #faf3e9;
}

tbody tr:hover {
    background: #f5e6d5;
}

/* ESTADOS */

.estado {
    display: inline-block;
    padding: 6px 12px;
    border-radius: 20px;
    background: #e1f6e9;
    color: #18733b;
    font-size: 13px;
    font-weight: bold;
}

.inactivo {
    background: #fde7e7;
    color: #a52a2a;
}

/* ACCIONES */

.btn-desactivar,
.btn-activar {
    padding: 9px 14px;
    border-radius: 20px;
    border: none;
    cursor: pointer;
    font-weight: bold;
    transition: .3s;
}

.btn-desactivar {
    background: #a52a2a;
    color: white;
}

.btn-desactivar:hover {
    background: #7d1e1e;
}

.btn-activar {
    background: #38764b;
    color: white;
}

.btn-activar:hover {
    background: #245b35;
}

/* PIE */

.pie {
    text-align: center;
    color: #9b8c7e;
    padding: 25px;
    font-size: 13px;
}

@media(max-width:700px) {
    header {
        padding: 25px 20px;
    }

    .panel {
        padding: 20px;
    }

    .barra {
        align-items: stretch;
        flex-direction: column;
    }

    .boton {
        text-align: center;
    }
}
</style>
</head>

<body>

<header>
    <h1>🍕 Administración de productos</h1>
    <p>Gestiona el menú de la pizzería.</p>

    <%
        String registro = request.getParameter("registro");

        if ("ok".equals(registro)) {
    %>
        <div class="mensaje exito">
            ✓ ¡Producto registrado correctamente!
        </div>
    <%
        } else if ("error".equals(registro)) {
    %>
        <div class="mensaje error">
            ✕ No se pudo registrar el producto.
        </div>
    <%
        }
    %>
</header>

<main class="contenido">
<section class="panel">

    <div class="barra">
        <h2>Productos registrados</h2>

        <a class="boton nuevo"
           href="<%= request.getContextPath() %>/ProductoFormularioServlet">
            + Nuevo producto
        </a>
    </div>

    <div class="tabla">
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Producto</th>
                <th>Tamaño</th>
                <th>Precio</th>
                <th>Descripción</th>
                <th>Estado</th>
                <th>Acciones</th>
            </tr>
        </thead>

        <tbody>
        <% if (productos != null && !productos.isEmpty()) {
            for (Producto p : productos) { %>

            <tr>
                <td><%= p.getIdProducto() %></td>
                <td><%= p.getNombre() %></td>
                <td><%= p.getTamano() == null ? "-" : p.getTamano() %></td>
                <td>$<%= String.format("%.2f", p.getPrecio()) %></td>
                <td><%= p.getDescripcion() == null ? "-" : p.getDescripcion() %></td>

                <td>
                    <% if (p.isActivo()) { %>
                        <span class="estado">Activo</span>
                    <% } else { %>
                        <span class="estado inactivo">Inactivo</span>
                    <% } %>
                </td>

                <td>
                    <% if (p.isActivo()) { %>
                        <form action="<%= request.getContextPath() %>/CambiarEstadoProductoServlet"
                              method="post">
                            <input type="hidden" name="id"
                                   value="<%= p.getIdProducto() %>">
                            <input type="hidden" name="activo" value="0">

                            <button type="submit"
                                    class="btn-desactivar"
                                    onclick="return confirm('¿Desactivar este producto?')">
                                Desactivar
                            </button>
                        </form>
                    <% } else { %>
                        <form action="<%= request.getContextPath() %>/CambiarEstadoProductoServlet"
                              method="post">
                            <input type="hidden" name="id"
                                   value="<%= p.getIdProducto() %>">
                            <input type="hidden" name="activo" value="1">

                            <button type="submit" class="btn-activar">
                                Activar
                            </button>
                        </form>
                    <% } %>
                </td>
            </tr>

        <% }
        } else { %>
            <tr>
                <td colspan="7" style="text-align:center; padding:30px;">
                    No hay productos registrados.
                </td>
            </tr>
        <% } %>
        </tbody>
    </table>
    </div>

    <br>

    <a class="boton volver"
       href="<%= request.getContextPath() %>/vistas/admin.jsp">
        ← Regresar al panel
    </a>

</section>
</main>

<footer class="pie">
    <strong>MI PIZZERÍA 🍕</strong>
    <p>El sabor que reúne momentos.</p>
</footer>

</body>
</html>
```