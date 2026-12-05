
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.pizzeria.modelo.Producto"%>
<%@page import="java.util.Locale"%>

<%
    if (session.getAttribute("usuario") == null ||
        !"cliente".equalsIgnoreCase((String)session.getAttribute("rol"))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Producto> productos =
        (List<Producto>) request.getAttribute("productos");

    // Fotografías diferentes para las pizzas
    String[] fotos = {
        "https://images.unsplash.com/photo-1513104890138-7c749659a591?w=700",
        "https://images.unsplash.com/photo-1571407970349-bc81e7e96d47?w=700",
        "https://images.unsplash.com/photo-1604382355076-af4b0eb60143?w=700",
        "https://images.unsplash.com/photo-1593560708920-61dd98c46a4e?w=700",
        "https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=700",
        "https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=700",
        "https://images.unsplash.com/photo-1571066811602-716837d681de?w=700",
        "https://images.unsplash.com/photo-1579751626657-72bc17010498?w=700",
        "https://images.unsplash.com/photo-1571407970349-bc81e7e96d47?w=701",
        "https://images.unsplash.com/photo-1513104890138-7c749659a591?w=701",
        "https://images.unsplash.com/photo-1604382355076-af4b0eb60143?w=701",
        "https://images.unsplash.com/photo-1593560708920-61dd98c46a4e?w=701"
    };
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Menú | La Fornatta</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: 'Segoe UI', Arial, sans-serif;
    background: #faf6ef;
    color: #29231f;
}

/* BARRA SUPERIOR */

header {
    background: #8f2025;
    color: white;
    padding: 18px 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    flex-wrap: wrap;
    gap: 15px;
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
    gap: 20px;
}

.usuario a {
    color: white;
    text-decoration: none;
    background: #a93437;
    padding: 11px 18px;
    border-radius: 25px;
    font-weight: bold;
    transition: .3s;
}

.usuario a:hover {
    background: #c84a43;
    transform: translateY(-2px);
}

/* PORTADA */

.portada {
    min-height: 340px;
    background:
        linear-gradient(90deg, rgba(35,18,13,.88), rgba(35,18,13,.2)),
        url("https://images.unsplash.com/photo-1513104890138-7c749659a591?w=1600")
        center/cover;
    display: flex;
    align-items: center;
    padding: 55px 8%;
    color: white;
}

.portada-contenido {
    max-width: 580px;
}

.etiqueta {
    color: #ffd27d;
    font-weight: bold;
    text-transform: uppercase;
    letter-spacing: 3px;
    font-size: 13px;
}

.portada h1 {
    font-size: clamp(36px, 5vw, 58px);
    margin: 15px 0;
    line-height: 1.1;
}

.portada p {
    font-size: 17px;
    line-height: 1.7;
    color: #f5e9dd;
}

.portada a {
    display: inline-block;
    margin-top: 15px;
    padding: 14px 25px;
    border-radius: 30px;
    background: #e8a13b;
    color: #291d13;
    text-decoration: none;
    font-weight: bold;
}

/* CONTENIDO */

.contenido {
    max-width: 1350px;
    margin: auto;
    padding: 55px 6%;
}

.titulo {
    text-align: center;
    margin-bottom: 35px;
}

.titulo small {
    color: #b52b2e;
    font-weight: bold;
    letter-spacing: 3px;
    text-transform: uppercase;
}

.titulo h2 {
    font-size: 36px;
    margin: 10px 0;
    color: #30231e;
}

.titulo p {
    color: #82766d;
}

/* BUSCADOR */

.busqueda {
    max-width: 480px;
    margin: 0 auto 35px;
}

.busqueda input {
    width: 100%;
    padding: 15px 20px;
    border: 1px solid #e5d9ca;
    border-radius: 30px;
    outline: none;
    font-size: 15px;
    background: white;
}

.busqueda input:focus {
    border-color: #a52b2e;
    box-shadow: 0 0 0 3px rgba(165,43,46,.1);
}

/* TARJETAS */

.contenedor {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 28px;
}

.pizza {
    background: white;
    border-radius: 19px;
    overflow: hidden;
    box-shadow: 0 7px 25px rgba(50,30,15,.08);
    transition: .3s;
    border: 1px solid #f0e8dd;
}

.pizza:hover {
    transform: translateY(-7px);
    box-shadow: 0 14px 30px rgba(50,30,15,.14);
}

.imagen-pizza {
    width: 100%;
    height: 210px;
    object-fit: cover;
    display: block;
}

.info-pizza {
    padding: 22px;
}

.info-pizza h2 {
    color: #8f2025;
    font-size: 22px;
    margin: 0 0 10px;
}

.descripcion {
    color: #81766d;
    font-size: 14px;
    line-height: 1.6;
    min-height: 43px;
}

.tamano {
    color: #75675c;
    font-size: 13px;
    margin: 12px 0;
}

.pie-tarjeta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 10px;
    margin-top: 18px;
}

.precio {
    color: #d47b20;
    font-size: 24px;
    font-weight: 800;
}

.cantidad {
    width: 65px;
    padding: 10px;
    border: 1px solid #e5d9ca;
    border-radius: 9px;
}

.boton {
    width: 100%;
    margin-top: 17px;
    border: none;
    border-radius: 10px;
    padding: 13px;
    background: #92252a;
    color: white;
    font-weight: bold;
    font-size: 14px;
    cursor: pointer;
    transition: .3s;
}

.boton:hover {
    background: #b63b38;
}

/* SIN PRODUCTOS */

.vacio {
    grid-column: 1/-1;
    text-align: center;
    background: white;
    border-radius: 15px;
    padding: 45px;
    color: #82766d;
}

/* PIE */

footer {
    background: #30231e;
    color: #e9d9c7;
    padding: 30px;
    text-align: center;
    margin-top: 50px;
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
        min-height: 300px;
    }

    .contenido {
        padding: 35px 18px;
    }
}
</style>
</head>

<body>

<header>
    <div class="logo">🍕 LA <span>FORNATTA</span></div>

    <div class="usuario">
        <span>Hola, <%= session.getAttribute("nombreUsuario") %></span>

        <a href="<%=request.getContextPath()%>/CarritoServlet">
            🛒 Mi carrito
        </a>
    </div>
</header>

<section class="portada">
    <div class="portada-contenido">
        <div class="etiqueta">Auténtico sabor italiano</div>

        <h1>Una pizza siempre mejora tu día.</h1>

        <p>
            Ingredientes deliciosos, sabores irresistibles
            y momentos que merecen compartirse.
        </p>

        <a href="#menu">Descubre nuestro menú ↓</a>
    </div>
</section>

<main class="contenido" id="menu">

    <div class="titulo">
        <small>Hechas para disfrutar</small>
        <h2>Nuestras deliciosas pizzas</h2>
        <p>Encuentra tu favorita y disfruta cada rebanada.</p>
    </div>

    <div class="busqueda">
        <input type="text" id="buscarPizza"
               placeholder="🔎 Buscar tu pizza favorita..."
               onkeyup="filtrarPizzas()">
    </div>

    <div class="contenedor">

        <% if (productos != null && !productos.isEmpty()) {
            int indice = 0;

            for (Producto p : productos) {
                String foto = fotos[indice % fotos.length];
                indice++;
        %>

        <div class="pizza">

            <img class="imagen-pizza"
                 src="<%=foto%>"
                 alt="Pizza <%=p.getNombre()%>"
                 loading="lazy">

            <div class="info-pizza">

                <h2><%=p.getNombre()%></h2>

                <p class="descripcion">
                    <%=p.getDescripcion()%>
                </p>

                <p class="tamano">
                    📏 Tamaño: <%=p.getTamano()%>
                </p>

                <form action="<%=request.getContextPath()%>/CarritoServlet"
                      method="POST">

                    <input type="hidden" name="idProducto"
                           value="<%=p.getIdProducto()%>">

                    <div class="pie-tarjeta">

                        <span class="precio">
                            $<%=String.format(Locale.US,"%.2f",p.getPrecio())%>
                        </span>

                        <input class="cantidad"
                               type="number"
                               name="cantidad"
                               value="1"
                               min="1"
                               max="50"
                               required>

                    </div>

                    <button class="boton" type="submit">
                        🛒 Agregar al carrito
                    </button>

                </form>

            </div>
        </div>

        <%  }
           } else { %>

            <div class="vacio">
                <h2>🍕 ¡Pronto tendremos pizzas!</h2>
                <p>No hay productos disponibles en este momento.</p>
            </div>

        <% } %>

    </div>

</main>

<footer>
    <strong>LA FORNATTA 🍕</strong>
    <p>El sabor que reúne momentos.</p>
    © 2026 Todos los derechos reservados.
</footer>

<script>
function filtrarPizzas() {
    let texto = document.getElementById("buscarPizza")
                       .value.toLowerCase();

    let pizzas = document.querySelectorAll(".pizza");

    pizzas.forEach(function(pizza) {
        let nombre = pizza.querySelector("h2").textContent.toLowerCase();
        let descripcion = pizza.querySelector(".descripcion")
                                .textContent.toLowerCase();

        pizza.style.display =
            nombre.includes(texto) || descripcion.includes(texto)
            ? ""
            : "none";
    });
}
</script>

</body>
</html>
