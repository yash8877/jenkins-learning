<%@page import="com.manage.views.Student"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
    String studentId = request.getParameter("id");
    Student student = null;

    if (studentId != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/testdb", "root", "Y@shraj2518");
            PreparedStatement ps = con.prepareStatement("SELECT * FROM student_details WHERE stdId = ?");
            ps.setString(1, studentId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                student = new Student(rs.getString("stdId"), rs.getString("stdName"), rs.getString("stdDepart"), 
                                      rs.getString("stdCity"), rs.getString("stdEmail"), rs.getString("stdGender"), 
                                      rs.getLong("stdContact"));
            }
        } 
        catch (Exception e) {
            e.printStackTrace();
        }
    }
    else {
        System.out.println("No ID provided in the URL.");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Registration Form</title>
<style>
body {
	font-family: Arial, sans-serif;
	margin: 20px;
}

form {
	max-width: 600px;
	margin: 0 auto;
	padding: 20px;
	border: 1px solid #ddd;
	border-radius: 5px;
	background-color: #f9f9f9;
}

label {
	display: block;
	margin-bottom: 8px;
	font-weight: bold;
}

input, select {
	width: 95%;
	padding: 10px;
	margin-bottom: 15px;
	border: 1px solid #ccc;
	border-radius: 4px;
}

.btn {
	margin-top: 20px;
	padding: 10px 20px;
	border-radius: 25px;
	background-color: #007bff;
	color: white;
	text-decoration: none;
	font-size: 16px;
	transition: background-color 0.3s ease;
	cursor: pointer;
}

.btn:hover {
	background-color: #0056b3;
}

.btn-secondary {
	background-color: #6c757d;
}

.btn-secondary:hover {
	background-color: #5a6268;
}

.gender-option {
	display: inline-block;
	margin-right: 15px;
}
</style>
</head>
<body>

	<h2>Edit Student</h2>





    <form action="edit" method="POST">
        <label for="studentId">Student ID</label>
        <input type="text" id="studentId" name="studentId" value="<%= student.getId() %>" readonly>
        
        <label for="name">Name</label>
        <input type="text" id="name" name="name" value="<%= student.getName() %>" required>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" value="<%= student.getEmail() %>" required>

        <label for="city">City</label>
        <input type="text" id="city" name="city" value="<%= student.getCity() %>" required>

        <label for="department">Department</label>
        <select id="department" name="department" required>
            <option value="MCA" <%= student.getDepart().equals("MCA") ? "selected" : "" %>>MCA</option>
            <option value="BTECH" <%= student.getDepart().equals("BTECH") ? "selected" : "" %>>BTECH</option>
            <option value="BCA" <%= student.getDepart().equals("BCA") ? "selected" : "" %>> BCA </option>
            <option value="BBA" <%= student.getDepart().equals("BBA") ? "selected" : "" %>> BBA </option>
            <option value="BSC" <%= student.getDepart().equals("BSC") ? "selected" : "" %>> BSC </option>
        </select>

        <label for="contact">Contact</label>
        <input type="tel" id="contact" name="contact" value="<%= student.getNumber() %>" required pattern="[0-9]{10}">

        <label for="gender">Gender</label>
        <select id="gender" name="gender" required>
            <option value="Male" <%= student.getGender().equals("Male") ? "selected" : "" %>>Male</option>
            <option value="Female" <%= student.getGender().equals("Female") ? "selected" : "" %>>Female</option>
            <option value="Other" <%= student.getGender().equals("Other") ? "selected" : "" %>>Other</option>
        </select>

        <div>
            <button type="submit" class="btn">Save Changes</button>
            <a href="index.jsp" class="btn btn-secondary">Cancel</a>
        </div>
    </form>

</body>
</html>
