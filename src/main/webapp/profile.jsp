<%@page import="com.manage.model.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Profile | Student Management System</title>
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

        .profile-pic {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background-color: #dfe3e6;
            margin: 20px auto;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .profile-pic img {
            width: 100%;
            height: 100%;
            border-radius: 50%;
            object-fit: cover;
        }

        .profile-info {
            margin: 15px 0;
            font-size: 18px;
            color: #555;
        }

        .profile-info span {
            font-weight: bold;
            color: #333;
        }

        .profile-container .profilebtn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            border-radius: 25px;
            background-color: #28a745;
            color: white;
            text-decoration: none;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        .profile-container .profilebtn:hover {
            background-color: #218838;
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
    <h2>User Profile</h2>
    
    <!-- Profile Picture Section (You can add user image dynamically) -->
    <div class="profile-pic">
        <img src="user.jpg" alt="Profile Picture"> <!-- Placeholder profile image -->
    </div>

    <!-- User Information -->
   <%
    	 Admin user = (Admin)session.getAttribute("admindetails");
   %>

    <div class="profile-info">
        <span>Name: </span><%= user.getName() %>
    </div>
    <div class="profile-info">
        <span>Email: </span><%= user.getEmail() %>
    </div>
    <div class="profile-info">
        <span>Gender: </span><%= user.getGender() %>
    </div>

    <!-- A button for user actions like editing profile or logging out -->
    <a href="editAdmin.jsp" class="profilebtn">Edit Profile</a>
</div>

</body>
</html>
