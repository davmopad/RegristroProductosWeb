<%@page import="Connect.cConnect"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Lista de Productos</title>
    </head>
    <body>
        <h2>Inventario de Productos</h2>
        <table border="1">
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Precio</th>
                <th>Stock</th>
            </tr>
            <%
                Connection con = cConnect.conectar();
                Statement stmt = con.createStatement();
                String sql = "SELECT * FROM productos";
                ResultSet rs = stmt.executeQuery(sql);
                while(rs.next()){
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("nombre") %></td>
                <td>$<%= rs.getDouble("precio") %></td>
                <td><%= rs.getInt("stock") %></td>
            </tr>
            <%
                }
                con.close();
            %>
        </table>
        <br>
        <a href="index.html">Volver</a>
    </body>
</html>
