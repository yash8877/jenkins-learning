<%@page import="com.manage.model.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile | Student Management System</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 0;
        }

        .profile-container {
            width: 100%;
            max-width: 450px;
            margin: 100px auto;
            padding: 20px;
            background-color: white;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            text-align: center;
        }

        .profile-container h2 {
            font-size: 28px;
            margin-bottom: 20px;
            color: #333;
        }

        .form-group {
            margin: 15px 0;
            text-align: left;
        }

        .form-group label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }

        .form-group input, .form-group select {
            width: 95%;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 16px;
        }

        .Pbtn {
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

        .Pbtn:hover {
            background-color: #0056b3;
        }

        .btn-secondary {
            background-color: #6c757d;
        }

        .btn-secondary:hover {
            background-color: #5a6268;
        }

        @media (max-width: 500px) {
            .profile-container {
                padding: 15px;
            }
        }
    </style>
</head>
<body>


<%@ include file = "navbar.jsp" %>
<div class="profile-container">
    <h2>Edit Profile</h2>
    
       <%
    	 Admin user = (Admin)session.getAttribute("admindetails");
   		%>

    <form action="editprofile" method="post">
        <!-- Name -->
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<%= user.getName()%>" required>
        </div>

        <!-- Email -->
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<%= user.getEmail() %>" required>
        </div>

        <!-- Gender -->
        <div class="form-group">
            <label for="gender">Gender:</label>
            <select id="gender" name="gender" required>
                <option value="Male" ${gender == 'Male' ? 'selected' : ''}>Male</option>
                <option value="Female" ${gender == 'Female' ? 'selected' : ''}>Female</option>
                <option value="Other" ${gender == 'Other' ? 'selected' : ''}>Other</option>
            </select>
        </div>

        <!-- Submit Button -->
        <div class="form-group">
            <button type="submit" class="Pbtn">Save Changes</button>
            <a href="profile.jsp" class="btn btn-secondary">Cancel</a>
        </div>
    </form>
</div>

</body>
</html>