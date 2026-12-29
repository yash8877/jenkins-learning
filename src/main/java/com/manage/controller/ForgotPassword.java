package com.manage.controller;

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


@WebServlet("/forgot_password")
public class ForgotPassword extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		PrintWriter out = resp.getWriter();
		
		String email = req.getParameter("email");
		String newPasswd = req.getParameter("newpaswd");
		
		if(newPasswd.length() >= 6) {
			
			try {
				
				Class.forName("com.mysql.cj.jdbc.Driver");
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb","root","Y@shraj2518");
				
				PreparedStatement ps = con.prepareStatement("update employee set empPassword=? where empEmail=?");
				ps.setString(1, newPasswd);
				ps.setString(2, email);
				
				int flag = ps.executeUpdate();
				
				if(flag > 0) {
		            out.print("<script>alert('Password Changed Successfully :)');</script>");
		            out.flush();
		            RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
		            rd.include(req, resp);
				}
				
				else {
		            out.print("<script>alert('Wrong Email or Password!!!');</script>");
		            out.flush();
		            RequestDispatcher rd = req.getRequestDispatcher("/forgotPassword.jsp");
		            rd.include(req, resp);
				}
				ps.close();
				con.close();
				
			} catch (Exception e) {
	            out.print("<script>alert('Exception: " + e.getMessage() + "');</script>");
	            out.flush();
	            RequestDispatcher rd = req.getRequestDispatcher("/forgotPassword.jsp");
	            rd.include(req, resp);

			}
		}
		
		else {
            out.print("<script>alert('Password must be 6 digit long!!!');</script>");
            out.flush();
            RequestDispatcher rd = req.getRequestDispatcher("/forgotPassword.jsp");
            rd.include(req, resp);
		}
		
	}

}
