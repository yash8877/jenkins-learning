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


@WebServlet("/edit")
public class EditStudent extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		PrintWriter out = resp.getWriter();
		
		String stId = req.getParameter("studentId");
		String stName = req.getParameter("name");
		String stDept = req.getParameter("department");
		String stCity = req.getParameter("city");
		String stEmail = req.getParameter("email");
		String stNumber = req.getParameter("contact");
		String stGender = req.getParameter("gender");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb","root","Y@shraj2518");
			
			PreparedStatement ps = con.prepareStatement("update student_details set stdName=?, stdDepart=?, stdCity=?, stdEmail=?, stdContact=?, stdGender=? where stdId=?");
			ps.setString(1, stName);
			ps.setString(2, stDept);
			ps.setString(3, stCity);
			ps.setString(4, stEmail);
			ps.setString(5, stNumber);
			ps.setString(6, stGender);
			ps.setString(7, stId);
			
			int execute = ps.executeUpdate();
			
			if(execute > 0) {
				
	            out.print("<script>alert('Student edited Successfully :)');</script>");
	            out.flush();
	            RequestDispatcher rd = req.getRequestDispatcher("/index.jsp");
	            rd.include(req, resp);
				
			}
			
			else {
	            out.print("<script>alert('Something went wrong :(');</script>");
	            out.flush();
	            RequestDispatcher rd = req.getRequestDispatcher("/editStudent.jsp");
	            rd.include(req, resp);
			}
			
		}
		catch (Exception e) {
			
            out.print("<script>alert('Exception: " + e.getMessage() + "');</script>");
            out.flush();
            RequestDispatcher rd = req.getRequestDispatcher("editStudent.jsp");
            rd.include(req, resp);
            
			
		}
	}
}
