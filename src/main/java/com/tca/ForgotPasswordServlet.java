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
import java.sql.ResultSet;

@WebServlet("/ForgotPassword")
public class ForgotPasswordServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");

        final String DB_URL = "jdbc:postgresql://localhost/student";
        final String DB_USER = "postgres";
        final String DB_PWD = "1234";

        try {

            Class.forName("org.postgresql.Driver");

            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PWD);

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE username=?"
            );

            ps.setString(1, username);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                request.setAttribute("username", username);

                RequestDispatcher rd =
                    request.getRequestDispatcher("ResetPassword.jsp");

                rd.forward(request, response);

            } else {

                request.setAttribute("msg", "Username not found");

                RequestDispatcher rd =
                    request.getRequestDispatcher("ForgotPassword.jsp");

                rd.forward(request, response);
            }

            rs.close();
            ps.close();
            con.close();

        } catch(Exception e) {

            e.printStackTrace();

            request.setAttribute("msg", "Database Error");

            RequestDispatcher rd =
                request.getRequestDispatcher("ForgotPassword.jsp");

            rd.forward(request, response);
        }
    }
}