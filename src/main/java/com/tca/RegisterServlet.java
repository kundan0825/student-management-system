package com.tca;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@WebServlet("/Register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String cpassword = request.getParameter("cpassword");

        if(!password.equals(cpassword)) {
            request.setAttribute("msg", "Password and Confirm Password do not match");
            RequestDispatcher rd = request.getRequestDispatcher("Register.jsp");
            rd.forward(request, response);
            return;
        }

        final String DB_URL = "jdbc:postgresql://localhost/student";
        final String DB_USER = "postgres";
        final String DB_PWD = "1234";

        try {
            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PWD);

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(username, password) VALUES(?, ?)"
            );

            ps.setString(1, username);
            ps.setString(2, password);

            int rows = ps.executeUpdate();

            if(rows > 0) {
                response.sendRedirect("Login.jsp");
            } else {
                request.setAttribute("msg", "Registration failed");
                RequestDispatcher rd = request.getRequestDispatcher("Register.jsp");
                rd.forward(request, response);
            }

            ps.close();
            con.close();

        } catch(Exception e) {
            e.printStackTrace();
            request.setAttribute("msg", "Username already exists or database error");
            RequestDispatcher rd = request.getRequestDispatcher("Register.jsp");
            rd.forward(request, response);
        }
    }
}