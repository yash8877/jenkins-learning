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

@WebServlet("/add")
public class AddStudent extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		PrintWriter out = resp.getWriter();
		
		String stId = req.getParameter("reg_number");
		String stName = req.getParameter("name");
		String stDept = req.getParameter("department");
		String stCity = req.getParameter("city");
		String stEmail = req.getParameter("email");
		String stNumber = req.getParameter("contact");
		String stGender = req.getParameter("gender");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb","root","Y@shraj2518");
			
			PreparedStatement ps = con.prepareStatement("insert into student_details values (?,?,?,?,?,?,?)");
			ps.setString(1, stId);
			ps.setString(2, stName);
			ps.setString(3, stDept);
			ps.setString(4, stCity);
			ps.setString(5, stEmail);
			ps.setString(6, stNumber);
			ps.setString(7, stGender);
			
			int execute = ps.executeUpdate();
			
			if(execute > 0) {
				
	            out.print("<script>alert('Student added Successfully :)');</script>");
	            out.flush();
	            RequestDispatcher rd = req.getRequestDispatcher("/index.jsp");
	            rd.include(req, resp);
				
			}
			
			else {
	            out.print("<script>alert('Something went wrong :(');</script>");
	            out.flush();
	            RequestDispatcher rd = req.getRequestDispatcher("/addstudent.jsp");
	            rd.include(req, resp);
			}
			
		}
		catch (Exception e) {
			
            out.print("<script>alert('Exception: " + e.getMessage() + "');</script>");
            out.flush();
            RequestDispatcher rd = req.getRequestDispatcher("addstudent.jsp");
            rd.include(req, resp);
            
			
		}
		
	}

}
