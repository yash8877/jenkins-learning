package com.manage.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class Register extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

		resp.setContentType("text/html");
		PrintWriter out = resp.getWriter();

		String name = req.getParameter("username");
		String email = req.getParameter("useremail");
		String password = req.getParameter("userpasswd");
		String confpwd = req.getParameter("confpasswd");
		String gender = req.getParameter("gender");

		if (password.equals(confpwd)) {
			
			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb", "root",
						"Y@shraj2518");

				String query = "select * from employee where empEmail = ?";
				PreparedStatement checkPst = con.prepareStatement(query);

				checkPst.setString(1, email);
				ResultSet rs = checkPst.executeQuery();

				if (rs.next()) {
					out.print(
							"<script>alert('User already exists. Please try with a different email or username.');</script>");
					out.flush();
					RequestDispatcher rd = req.getRequestDispatcher("/register.jsp");
					rd.include(req, resp);
				}

				else {

					PreparedStatement ps = con.prepareStatement("insert into employee values(?,?,?,?,?)");
					ps.setString(1, "101");
					ps.setString(2, name);
					ps.setString(3, email);
					ps.setString(4, password);
					ps.setString(5, gender);

					int get = ps.executeUpdate();

					if (get > 0) {
						out.print("<script>alert('User Registered Successfully :) ');</script>");
						out.flush();
						RequestDispatcher rd = req.getRequestDispatcher("/login.jsp");
						rd.include(req, resp);
					} else {
						out.print("<script>alert('Error Occurred!!! Not registered :(');</script>");
						out.flush();
						RequestDispatcher rd = req.getRequestDispatcher("/register.jsp");
						rd.include(req, resp);
					}

					ps.close();
					con.close();
				}
				
				
			} 
			
			catch (Exception e) {
				out.print("<script>alert('Exception: " + e.getMessage() + "');</script>");
				out.flush();
				RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
				rd.include(req, resp);
			}
		}
		
		
		else {
			out.print("<script>alert('Password and confirm password don\\'t match!');</script>");
			out.flush();
			RequestDispatcher rd = req.getRequestDispatcher("register.jsp");
			rd.include(req, resp);
		}

		out.close();
	}
}
