<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("rol") == null ||
        !session.getAttribute("rol").equals("cajero")) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<String[]> pagos =
        (List<String[]>) request.getAttribute("pagos");

    double totalIngresos = 0;

    if (pagos != null) {
        for (String[] p : pagos) {
            totalIngresos += Double.parseDouble(p[4]);
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Historial de pagos | Mi Pizzería</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #faf6ef;
            margin: 0;
            padding: 30px 20px;
            color: #30231e;
        }

        .contenedor {
            max-width: 1150px;
            margin: auto;
            background: #fffdf9;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 7px 25px rgba(50,30,15,.08);
            border: 1px solid #eee3d5;
        }

        h1 {
            color: #8f2025;
            text-align: center;
            margin-top: 0;
            margin-bottom: 25px;
        }

        .total {
            background: #f8eadb;
            color: #8f2025;
            padding: 22px;
            border-radius: 12px;
            font-size: 21px;
            font-weight: bold;
            text-align: center;
            margin: 25px 0;
            border-left: 5px solid #b18443;
        }

        .cantidad {
            color: #6b5547;
            margin: 20px 0;
        }

        .tabla {
            overflow-x: auto;
            border-radius: 12px;
            border: 1px solid #eee3d5;
        }

        table {
            width: 100%;
            min-width: 750px;
            border-collapse: collapse;
        }

        th {
            background: #8f2025;
            color: white;
            padding: 15px;
            font-size: 14px;
        }

        td {
            padding: 14px;
            border-bottom: 1px solid #eee3d5;
            text-align: center;
        }

        tbody tr:nth-child(even) {
            background: #faf3e9;
        }

        tbody tr:hover {
            background: #f5e6d5;
        }

        .botones {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 25px;
        }

        .boton {
            display: inline-block;
            background: #8f2025;
            color: white;
            padding: 12px 22px;
            text-decoration: none;
            border-radius: 25px;
            font-weight: bold;
            transition: .3s;
        }

        .boton:hover {
            background: #b63b38;
            transform: translateY(-2px);
        }

        .boton-secundario {
            background: #b18443;
        }

        .boton-secundario:hover