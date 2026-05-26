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
import java.util.ArrayList;
import java.util.List;

import com.tca.entity.Student;


@WebServlet("/DisplayStudent")
public class DisplayStudentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		response.setContentType("text/html");
		
		
		
		//database connect
		
				final String DB_URL = "jdbc:postgresql://localhost/student";
				final String DB_USER = "postgres";
				final String DB_PWD = "1234";
				final String DB_DRIVER = "org.postgresql.Driver"; 
				
			Connection con = null;
			PreparedStatement ps = null; 
			ResultSet rs = null;
						
			String sbtn = request.getParameter("sbtn");
			String srno = request.getParameter("srno");
			int page = 1;

			String pageParam = request.getParameter("page");

			if(pageParam != null){
			    page = Integer.parseInt(pageParam);
			}

			int recordsPerPage = 5;

			int start = (page - 1) * recordsPerPage;
			
			List<Student> L = new ArrayList<Student>();

			
		try 
		{
			Class.forName(DB_DRIVER);
			con = DriverManager.getConnection(DB_URL,DB_USER,DB_PWD);
			
			
			if(sbtn==null || srno == null || srno.isEmpty() || sbtn.equals("Refresh")) {
			    ps = con.prepareStatement("SELECT * FROM student_info ORDER BY rno LIMIT ? OFFSET ?");
			    ps.setInt(1, recordsPerPage);
			    ps.setInt(2, start);
			}
			else if(sbtn.equals("Search")){
				ps = con.prepareStatement("SELECT * FROM student_info WHERE rno = ?");
				ps.setInt(1, Integer.parseInt(srno));
			}
			
			rs = ps.executeQuery();
			
			while(rs.next()) {
				int rno     = rs.getInt("rno");
				String name = rs.getString("name");
				double per  = rs.getDouble("per");
			
				L.add(new Student(rno,name,per));
			}
			
			PreparedStatement countPs = con.prepareStatement("SELECT COUNT(*) FROM student_info");
			ResultSet countRs = countPs.executeQuery();

			int totalRecords = 0;

			if(countRs.next()) {
			    totalRecords = countRs.getInt(1);
			}

			int totalPages = (int)Math.ceil((double)totalRecords / recordsPerPage);

			request.setAttribute("currentPage", page);
			request.setAttribute("totalPages", totalPages);

			countRs.close();
			countPs.close();
			int total = L.size();
			double sum = 0;
			double avg = 0;

			for(Student s : L) {
			    sum = sum + s.getPer();
			}

			if(total > 0) {
			    avg = Math.round((sum / total) * 100.0) / 100.0;
			}
			
			String topperName = "No Student";
			double topperPer = 0;

			for(Student s : L) {

			    if(s.getPer() > topperPer) {

			        topperPer = s.getPer();
			        topperName = s.getName();
			    }
			}

			request.setAttribute("topperName", topperName);
			request.setAttribute("topperPer", topperPer);

			request.setAttribute("total", total);
			request.setAttribute("avg", avg);
			request.setAttribute("students", L);
			RequestDispatcher rd = request.getRequestDispatcher("./DisplayAllStudent.jsp");
			rd.forward(request, response);
			
			
		}
		catch(Exception e ) {
			System.out.println("Unable to fetch record...!!!");
			e.printStackTrace();
		}
		finally {
			try {
				if(rs != null) rs.close();
				if(ps != null) ps.close();
				if(con != null) con.close();

			}catch(Exception e) {
				e.printStackTrace();
			}
		}
	}


}
