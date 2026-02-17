<%@page import="Connect.cConnect"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Registro</title>
    </head>
    <body>
        <%
            String nom = request.getParameter("nombre");
            String pre = request.getParameter("precio");
            String sto = request.getParameter("stock");
            
            if(nom != null && pre != null && sto != null){
                Connection con = cConnect.conectar();
                Statement stmt = con.createStatement();
                String sql = "INSERT INTO productos (nombre, precio, stock)"
                + " VALUES ('" + nom + "', " + pre + ", " + sto + ")";
                
                int filas = stmt.executeUpdate(sql);
                if(filas > 0){
                    out.println("<h3>Producto registrado</h3>");
                } else {
                    out.println("<h3>error</h3>");
                }
                con.close();
            } else {
                out.println("<h3>Sin datos</h3>");
            }
        %>
        <br>
        <a href="index.html">Registrar otro</a> | 
        <a href="lista.jsp">Ver Lista</a>
    </body>
</html>
