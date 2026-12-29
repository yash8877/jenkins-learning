package com.manage.student.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.manage.views.Student;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/GetStudents")
public class GetStudents extends HttpServlet{
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		List<Student> studentList = new ArrayList<Student>();
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb","root","Y@shraj2518");
			
			PreparedStatement ps = con.prepareStatement("select * from student_details");
			
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				String id = rs.getString("stdId");
				String name = rs.getString("stdName");
				String depart = rs.getString("stdDepart");
				String city = rs.getString("stdCity");
				String email = rs.getString("stdEmail");
				String gender = rs.getString("stdGender");
				long number = rs.getLong("stdContact");
			
				studentList.add(new Student(id, name, depart, city, email, gender, number));
			}
	        rs.close();
	        ps.close();
	        con.close();
			
		} 

		catch (Exception e) {
			e.printStackTrace();
		}
		
		req.setAttribute("studentList", studentList);
        // Forward the request to home.jsp
        RequestDispatcher dispatcher = req.getRequestDispatcher("index.jsp");
        dispatcher.forward(req, resp);
	}

}
