package com.manage.student.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/delete")
public class DeleteStudent extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		PrintWriter out = resp.getWriter();
		
		String id = req.getParameter("studentId");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb","root","Y@shraj2518");
			
			PreparedStatement ps = con.prepareStatement("delete from student_details where stdId = ?");
			ps.setString(1, id);
			
			int delete = ps.executeUpdate();
			
			if(delete > 0) {
	            out.print("<script>alert('Student deleted Successfully :)');</script>");
	            out.flush();
	            RequestDispatcher rd = req.getRequestDispatcher("/index.jsp");
	            rd.include(req, resp);
			}
			else {
	            out.print("<script>alert('Something went wrong :(');</script>");
	            out.flush();
	            RequestDispatcher rd = req.getRequestDispatcher("/index.jsp");
	            rd.include(req, resp);
			}
		} 
		
		catch (Exception e) {
            out.print("<script>alert('Exception: " + e.getMessage() + "');</script>");
            out.flush();
            RequestDispatcher rd = req.getRequestDispatcher("/index.jsp");
            rd.include(req, resp);
		}
	}

}
