package com.manage.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.manage.model.Admin;
import com.mysql.cj.protocol.x.SyncFlushDeflaterOutputStream;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/login")
public class Login extends HttpServlet{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		PrintWriter out = resp.getWriter();
		HttpSession session = req.getSession();
		
		String email = req.getParameter("email");
		String password = req.getParameter("passwd");
		
		try {
			
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb","root","Y@shraj2518");
			
			PreparedStatement ps = con.prepareStatement("select * from employee where empEmail = ?");
			ps.setString(1, email);
			//ps.setString(2, password);
			
			ResultSet rs = ps.executeQuery();
			
			if(rs.next()) {
				
				String storedPassword = rs.getString("empPassword");
				if(storedPassword.equals(password)) {
					Admin admin = new Admin();
					System.out.println(rs.getString("empId"));
					admin.setName(rs.getString("empName"));
					admin.setEmail(rs.getString("empEmail"));
					admin.setGender(rs.getString("empGender"));
					
					session.setAttribute("admindetails", admin);
					RequestDispatcher rd = req.getRequestDispatcher("/index.jsp");
					rd.forward(req, resp);
				}
				
				else {
		            out.print("<script>alert('Wrong Email or Password!!!');</script>");
		            out.flush();
		            RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
		            rd.include(req, resp);
				}
			}
			
			else {
	            out.print("<script>alert('No account found with this email or username.Please make an account first....');</script>");
	            out.flush();
	            RequestDispatcher rd = req.getRequestDispatcher("/register.jsp");
	            rd.include(req, resp);

			}
			rs.close();
			ps.close();
			con.close();
		} 
		
		catch (Exception e) {
            out.print("<script>alert('Exception: " + e.getMessage() + "');</script>");
            out.flush();
            RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
            rd.include(req, resp);
		}
		
	}

}
