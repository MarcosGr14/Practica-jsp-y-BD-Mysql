<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultados del Registro</title>
    <link rel="stylesheet" href="style-resultados.css">
</head>
<body>

    <div class="retro-window">
        <h2>GRACIAS POR SU PARTICIPACIÓN</h2>
        
        <%
        String nombre = request.getParameter("user");
        String direccion = request.getParameter("dicId");
        String password = request.getParameter("password");
        String provincia = request.getParameter("Provincia");
        String[] herramientas = request.getParameterValues("Herramientas");

        String herramientasString = "";
        if (herramientas != null) {
            herramientasString = String.join(", ", herramientas);
        }
        %>
        
        <div class="datos-usuario">
            <p><strong>Nombre:</strong> <%= nombre %></p>
            <p><strong>Dirección:</strong> <%= direccion %></p>
            <p><strong>Password:</strong> <%= password %></p>
            <p><strong>Provincia:</strong> <%= provincia %></p>
            
            <p><strong>Herramientas:</strong></p>
            <ul class="lista-herramientas">
            <%
            if(herramientas != null){
                for(String h : herramientas){
            %>
                <li><%= h %></li>
            <%
                }
            }
            %>
            </ul>
        </div>

        <div class="db-status">
            <%
            try {
                Class.forName("com.mysql.jdbc.Driver");
                Connection dbconect = DriverManager.getConnection("jdbc:mysql://localhost:3306/resultados", "root", "");
                Statement dbstatement = dbconect.createStatement();
                String insertarsql = "INSERT INTO resultados (nombre, direccion, password, provincia, herramientas) VALUES ('"+nombre+"', '"+direccion+"','"+password+"','"+provincia+"','"+herramientasString+"')";
                dbstatement.executeUpdate(insertarsql);
                
                out.print("✅ Registro exitoso, ¡Muchas Gracias!");
            } catch (Exception e) {
                out.print("❌ Error en la base de datos: " + e.getMessage());
            }
            %>
        </div>
    </div>

</body>
</html>