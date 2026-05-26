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
import java.sql.ResultSet;
import java.sql.SQLException;


@WebServlet("/AddStudent")
public class AddStudentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		RequestDispatcher rd = request.getRequestDispatcher("./AddStudent.jsp");
		rd.forward(request, response);
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		response.setContentType("text/html");
		PrintWriter out = response.getWriter();
		//database connect
		
		final String DB_URL = "jdbc:postgresql://localhost/student";
		final String DB_USER = "postgres";
		final String DB_PWD = "1234";
		final String DB_DRIVER = "org.postgresql.Driver"; 
		
		
		//JDBC
		
		    ResultSet rs = null;
			Connection con = null;
			PreparedStatement ps = null; 
			
			try {
				Class.forName(DB_DRIVER);
				con = DriverManager.getConnection(DB_URL,DB_USER,DB_PWD);
				con.setAutoCommit(false);


				int rno = Integer.parseInt(request.getParameter("rno"));
				String nm = request.getParameter("nm").trim();
				double per = Double.parseDouble(request.getParameter("per"));
				
				if (per < 0 || per > 100) {
				    request.setAttribute("msg", "Percentage must be between 0 and 100");
				    RequestDispatcher rd = request.getRequestDispatcher("AddStudent.jsp");
				    rd.forward(request, response);
				    return;
				}
				
				// CHECK DUPLICATE
				PreparedStatement checkPs = con.prepareStatement(
				    "SELECT rno FROM student_info WHERE rno = ?"
				);

				checkPs.setInt(1, rno);

				 rs = checkPs.executeQuery();

				if (rs.next()) {

				    request.setAttribute("msg", "User already exists with this Roll Number");

				    RequestDispatcher rd = request.getRequestDispatcher("./AddStudent.jsp");
				    rd.forward(request, response);

				    return;
				}

				
				ps = con.prepareStatement("INSERT INTO student_info VALUES (?, ?, ?)");			
				ps.setInt(1, rno);
				ps.setString(2, nm);
				ps.setDouble(3, per);
				
				ps.executeUpdate();

				con.commit();
				
				response.sendRedirect("DisplayStudent");		
				}
			catch(Exception e ) {
				try {
					if(con!=null) {
					con.rollback();}
				} catch (SQLException e1) {
					
					e1.printStackTrace();
				}
				e.printStackTrace();
			}
			finally {
				try {
					if(con!=null) {
					con.close();}
				}catch(Exception e) {
					
				}
			}
			
	}

}
