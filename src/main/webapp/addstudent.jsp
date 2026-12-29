<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration Form</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }

        form {
            max-width: 590px;
            margin: 0 auto;
            margin-top: 60px;
            padding: 20px;
            border: 2px solid #ddd;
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

        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        button:hover {
            background-color: #45a049;
        }

        .gender-option {
            display: inline-block;
            margin-right: 15px;
        }
    </style>
</head>
<body>

<div style="background-color: #72BF78; height: 50px; position: fixed; top: 0; left: 0; width: 100%; z-index: 1000;">
    <h2 style="margin: 0; padding: 10px 0; text-align: center; color: white;">Student Registration Form</h2>
</div>


    <form action="add" method="POST">
        <label for="reg_number">Registration Number</label>
        <input type="text" id="reg_number" name="reg_number" placeholder="Enter your registration number" required>

        <label for="name">Name</label>
        <input type="text" id="name" name="name" placeholder="Enter your name" required>

        <label for="department">Department</label>
        <select id="department" name="department" required>
            <option value="" disabled selected>Select your department</option>
            <option value="BTECH">BTECH</option>
            <option value="BCA">BCA</option>
            <option value="MCA">MCA</option>
            <option value="BBA">BBA</option>
            <option value="BSC">BSC</option>
        </select>



        <label for="city">City</label>
        <input type="text" id="city" name="city" placeholder="Enter your city" required>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" placeholder="Enter your email" required>

        <label for="contact">Contact</label>
        <input type="tel" id="contact" name="contact" placeholder="Enter your contact number" required pattern="[0-9]{10}">
        
        
		<label for="gender">Gender</label>
        <div class="gender-option">
            <input type="radio" id="male" name="gender" value="Male" required>
            <label for="male">Male</label>
        </div>
        <div class="gender-option">
            <input type="radio" id="female" name="gender" value="Female" required>
            <label for="female">Female</label>
        </div>
        <div class="gender-option">
            <input type="radio" id="other" name="gender" value="Other" required>
            <label for="other">Other</label>
        </div>

        <button type="submit" style="margin-left:490px;">Submit</button>
    </form>

</body>
</html>

