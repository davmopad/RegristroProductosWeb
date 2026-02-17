/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Connect;
import java.sql.*;
/**
 *
 * @author davmo
 */
public class cConnect {
    public static Connection conectar() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            String url = "jdbc:mysql://localhost:3306/tienda?useSSL=false&serverTimezone=UTC";
            con = DriverManager.getConnection(url, "root", "admin$1234");
        } catch (ClassNotFoundException | SQLException e) {
            System.out.println("error" + e.getMessage());
        }
        return con;
    }  
}
