<%@page import="com.manage.model.Admin"%>
<%@ page import="com.manage.views.Student" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Home Page | Student Management System</title>
<!-- Link to External CSS -->
<link rel="stylesheet" href="CSS/indexstyle.css">
<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

<style>
table {
	font-family: arial, sans-serif;
	border-collapse: collapse;
	width: 100%;
	margin-top: 30px;
}

.td{
	border: 1px solid #dddddd;
	text-align: left;
	padding: 8px;
}
.th{
	border: 1px solid #dddddd;
	text-align: left;
	padding: 8px;
}

tr:nth-child(even) {
	background-color: #dddddd;
}

a {
	text-decoration: none;
	color: blue;
}

a:hover {
	color: darkblue;
}


.popup {
	display: none; /* Hidden by default */
	position: fixed;
	left: 0;
	top: 0;
	width: 100%;
	height: 100%;
	background-color: rgba(0, 0, 0, 0.5);
	/* Black background with transparency */
	z-index: 1000;
	justify-content: center;
	align-items: center;
}

.popup-content {
	background-color: white;
	padding: 20px;
	border-radius: 5px;
	text-align: center;
	width: 300px;
}

.close {
	cursor: pointer;
	color: #aaa;
	float: right;
	font-size: 20px;
	font-weight: bold;
}

.close:hover, .close:focus {
	color: black;
	text-decoration: none;
	cursor: pointer;
}
</style>
</head>
<body>




<%

	Admin admin = (Admin) session.getAttribute("admindetails");
	if (admin == null) {
    	response.sendRedirect("login.jsp");
    	return;
	}
%>


<%@ include file = "navbar.jsp" %>

	<!-- Main Content -->
	<div class="container mt-5">
		<h1>Welcome to the Home Page, <%= admin.getName() %></h1>
		<p>Here you can add, edit & delete the student.</p>

		<a class="btn btn-success" href="addstudent.jsp" role="button">Add
			student</a>
			<a href="GetStudents">Load Students</a>
			

		<table  style="border: 1px solid black;">
			<thead>
				<tr>
					<th class="th">Registration Number</th>
					<th class="th">Name</th>
					<th class="th">Department</th>
					<th class="th">City</th>
					<th class="th">Email</th>
					<th class="th">Contact</th>
					<th class="th">Action</th>
				</tr>
			</thead>
        <tbody>
            <!-- JSP scriptlet to iterate over the studentList -->
            <%
                List<Student> studentList = (List<Student>) request.getAttribute("studentList");
                if (studentList != null) {
                    for (Student student : studentList) {
            %>
            <tr>
                <td class="td"><%= student.getId() %></td>
                <td class="td"><%= student.getName() %></td>
                <td class="td"><%= student.getDepart() %></td>
                <td class="td"><%= student.getCity() %></td>
                <td class="td"><%= student.getEmail() %></td>
                <td class="td"><%= student.getNumber() %></td>
                <td class="td">
                    <a href="editStudent.jsp?id=<%= student.getId()%>" class="btn btn-info">Edit</a> | 
                    <button type="button" class="btn btn-danger" onclick="openModal('<%= student.getId() %>')">Delete</button>
                </td>
            </tr>
            <%
                    }
                }
            %>
        </tbody>
    </table>
	</div>

<!-- Modal Structure -->
<div id="deleteModal" class="modal" style="display:none;">
    <div class="modal-content" style="background-color:#f9f9f9; padding:20px; border-radius:10px; width:300px; margin:0 auto; text-align:center;">
        <h2>Delete Student</h2>
        <p>Are you sure you want to delete this student?</p>
        <!-- Delete Form -->
        <form action="delete" method="POST">
            <input type="hidden" id="studentId" name="studentId" value="${student.getId()}">
            <button type="submit" class="btn" style="background-color: #dc3545; color:white; padding:10px 20px; border-radius:5px; border:none;">Confirm Delete</button>
            <button type="button" class="btn" onclick="closeModal()" style="background-color: #6c757d; color:white; padding:10px 20px; border-radius:5px; border:none;">Cancel</button>
        </form>
    </div>
</div>

<script>
    // Function to open the modal and set the student ID
    function openModal(studentId) {
        document.getElementById("deleteModal").style.display = "block";
        document.getElementById("studentId").value = studentId; // Pass student ID to hidden input
    }

    // Function to close the modal
    function closeModal() {
        document.getElementById("deleteModal").style.display = "none";
    }
</script>










	<div style="height: 148px;"></div>

	<!-- Footer Section -->
	<footer class="bg-dark text-white text-center py-4 mt-auto">
		<div class="container">
			<p>Stay connected with us!</p>
			<div class="social-icons">
				<a href="#"><i class="fa fa-instagram"
					style="font-size: 45px; color: rgb(225, 48, 108)"></i></a> &nbsp;&nbsp;
				<a href="#"><i class="fa fa-facebook-square"
					style="font-size: 45px; color: rgb(24, 119, 242)"></i></a> &nbsp;&nbsp;
				<a href="#"><i class="fa fa-linkedin-square"
					style="font-size: 45px; color: rgb(10, 102, 194)"></i></a> &nbsp;&nbsp;
				<a href="#"><i class="fa fa-github-square"
					style="font-size: 45px; color: rgb(51, 51, 51)"></i></a>

			</div>
			<br>
			<p>&copy; 2024 Yash Raj. All Rights Reserved.</p>
		</div>
	</footer>

	<!-- Bootstrap JS -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


