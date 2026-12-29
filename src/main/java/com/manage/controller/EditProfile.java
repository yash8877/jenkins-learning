package com.manage.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import com.manage.model.Admin;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/editprofile")
public class EditProfile extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession();
		PrintWriter out = resp.getWriter();
		
		Admin user = (Admin)session.getAttribute("admindetails");
		
		String oldEmail = user.getEmail();
		
		String newName = req.getParameter("name");
		String newEmail = req.getParameter("email");
		String newGender = req.getParameter("gender");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb","root","Y@shraj2518");
			
			PreparedStatement statement = con.prepareStatement("update employee set empName=? , empEmail = ?, empGender = ? where empEmail = ?");
			statement.setString(1, newName);
			statement.setString(2, newEmail);
			statement.setString(3, newGender);
			statement.setString(4, oldEmail);
			
			int flag = statement.executeUpdate();
			
			if(flag > 0) {
				
				
                user.setName(newName);
                user.setEmail(newEmail);
                user.setGender(newGender);
                session.setAttribute("admindetails", user);

                // Redirect to home page
                resp.sendRedirect("index.jsp");
			}
			else {
				
	            out.print("<script>alert('Something went wrong!!!');</script>");
	            out.flush();
	            RequestDispatcher rd = req.getRequestDispatcher("/profile.jsp");
	            rd.include(req, resp);
				
			}
			
			statement.close();
			con.close();
		} 
		catch (Exception e) {
			 e.printStackTrace();  
	         resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "An error occurred during the update process.");
		}
	}

}
