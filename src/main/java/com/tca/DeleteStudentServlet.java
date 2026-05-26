package com.tca;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

@WebServlet("/DeleteStudent")
public class DeleteStudentServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		int rno = Integer.parseInt(request.getParameter("rno"));
		final String DB_URL = "jdbc:postgresql://localhost/student";
		final String DB_USER = "postgres";
		final String DB_PWD = "1234";

		try {
			Class.forName("org.postgresql.Driver");

			Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PWD);

			PreparedStatement ps = con.prepareStatement("DELETE FROM student_info WHERE rno=?");
			ps.setInt(1, rno);

			int rows = ps.executeUpdate();
			if (rows > 0) {
			    request.getSession().setAttribute("msg", "Student Deleted Successfully");
			} else {
			    request.getSession().setAttribute("msg", "Student Not Found");
			}

			response.sendRedirect(request.getContextPath() + "/DisplayStudent");
			} catch (Exception e) {
			e.printStackTrace();
		}
	}
}