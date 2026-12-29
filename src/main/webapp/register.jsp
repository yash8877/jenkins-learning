<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>

<html lang="en" dir="ltr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Registration | Student Management System</title>
<link rel="stylesheet" href="CSS/style.css">
</head>
<body>
	<div class="wrapper">
		<h2>Registration</h2>
		<form action="register" method="post">
			<div class="input-box">
				<input type="text" name="username" placeholder="Enter your name" required>
			</div>
			<div class="input-box">
				<input type="text" name="useremail" placeholder="Enter your email" required>
			</div>
			<div class="input-box">
				<input type="password" name="userpasswd" placeholder="Create password" required>
			</div>
			<div class="input-box">
				<input type="password" name="confpasswd" placeholder="Confirm password" required>
			</div>

			<div class="form-group">
				<label>Gender</label>
				<div class="gender-group">
					<label><input type="radio" name="gender" value="male" required> Male</label>&nbsp;&nbsp;
					<label><input type="radio" name="gender" value="female" required> Female</label>&nbsp;&nbsp;
					<label><input type="radio" name="gender" value="other" required> Other</label>
				</div>
			</div>
			<br>
			<div class="input-box button">
				<input type="Submit" value="Register Now">
			</div>
			<div class="text">
				<h3>
					Already have an account? <a href="login.jsp">Login now</a>
				</h3>
			</div>
		</form>
	</div>
</body>
</html>