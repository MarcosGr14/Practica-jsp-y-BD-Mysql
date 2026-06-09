<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Resultados</title>
</head>
<body>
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
<h2>GRACIAS POR SU PARTICIPACION</h2>
Nombre: <%= nombre %><br>
Direccion: <%= direccion %><br>
Password: <%= password %><br>
Provincia: <%= provincia %><br>
Herramientas:<br>

<%
if(herramientas != null){

    for(String h : herramientas){
%>

<%= h %><br>

<%
    }
}

Class.forName("com.mysql.jdbc.Driver");
Connection dbconect = DriverManager.getConnection("jdbc:mysql://localhost:3306/resultados", "root", "");
Statement dbstatement = dbconect.createStatement();
String insertarsql = "INSERT INTO resultados (nombre, direccion, password, provincia, herramientas) VALUES ('"+nombre+"', '"+direccion+"','"+password+"','"+provincia+"','"+herramientasString+"')";
dbstatement.executeUpdate(insertarsql);
out.print("Registro exitoso, Muchas Gracias!!");
%>

</body>
</html>