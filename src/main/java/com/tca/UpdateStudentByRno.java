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

@WebServlet("/UpdateStudent")
public class UpdateStudentByRno extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	    final String DB_URL = "jdbc:postgresql://localhost/student";
	    final String DB_USER = "postgres";
	    final String DB_PWD = "1234";

	    try {
	        Class.forName("org.postgresql.Driver");

	        Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PWD);

	        int rno = Integer.parseInt(request.getParameter("rno"));

	        PreparedStatement ps = con.prepareStatement(
	            "SELECT * FROM student_info WHERE rno=?"
	        );

	        ps.setInt(1, rno);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            request.setAttribute("rno", rs.getInt("rno"));
	            request.setAttribute("nm", rs.getString("name"));
	            request.setAttribute("per", rs.getDouble("per"));
	        }

	        RequestDispatcher rd = request.getRequestDispatcher("UpdateStudent.jsp");
	        rd.forward(request, response);

	        rs.close();
	        ps.close();
	        con.close();

	    } catch (Exception e) {
	        e.printStackTrace();
	        response.getWriter().println("Error: " + e.getMessage());
	    }
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.setContentType("text/html");
		PrintWriter out = response.getWriter();
		//database connect
		
		final String DB_URL = "jdbc:postgresql://localhost/student";
		final String DB_USER = "postgres";
		final String DB_PWD = "1234";
		final String DB_DRIVER = "org.postgresql.Driver"; 
		
		Connection con = null;
		PreparedStatement ps = null;
		
		try {
			
			Class.forName("org.postgresql.Driver");

		con = DriverManager.getConnection(DB_URL, DB_USER, DB_PWD);
		con.setAutoCommit(false);

		
		int rno = Integer.parseInt(request.getParameter("rno"));
		String nm = request.getParameter("nm").trim();
		double per = Double.parseDouble(request.getParameter("per"));
		
		if (per < 0 || per > 100) {
		    request.setAttribute("msg", "Percentage must be between 0 and 100");
		    RequestDispatcher rd = request.getRequestDispatcher("UpdateStudent.jsp");
		    rd.forward(request, response);
		    return;
		}
		ps = con.prepareStatement("UPDATE student_info SET name = ? , per = ? WHERE rno = ?;");			
		ps.setString(1, nm);
		ps.setDouble(2, per);
		ps.setInt(3, rno);
		
		
		ps.executeUpdate();

		con.commit();
		
		response.sendRedirect("DisplayStudent");
		
			
		 } catch (Exception e) {

	            try {
	                if (con != null) con.rollback();
	            } catch (Exception ex) {
	                ex.printStackTrace();
	            }

	            e.printStackTrace();

	        } finally {

	            try {
	                if (ps != null) ps.close();
	                if (con != null) con.close();
	            } catch (Exception e) {
	                e.printStackTrace();
	            }
	        }
	    }
	}