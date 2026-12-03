<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Attendance Management System</title>

<style>
* {
	box-sizing: border-box;
}

body {
	font-family: Arial, sans-serif;
	background-color: #F5F3EF;
	margin: 0;
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
}

.container {
	background-color: #FFFFFF;
	width: 440px;
	padding: 40px 35px;
	border: 1px solid #E8E4DC;
	border-radius: 15px;
	text-align: center;
}


h1 {
	color: #252525;
	font-size: 25px;
	margin-bottom: 8px;
}

.subtitle {
	color: #77736D;
	font-size: 14px;
	margin-bottom: 25px;
}

hr {
	border: none;
	border-top: 1px solid #EAE6DF;
	margin-bottom: 25px;
}

h2 {
	color: #292929;
	font-size: 21px;
	margin-bottom: 8px;
}

.description {
	color: #77736D;
	font-size: 14px;
	margin-bottom: 25px;
}

.login-btn {
	display: block;
	width: 100%;
	padding: 15px;
	margin-bottom: 15px;
	border-radius: 7px;
	text-decoration: none;
	color: white;
	font-size: 15px;
	font-weight: bold;
	transition: 0.3s;
}

.student {
	background-color: #A66B50;
}

.student:hover {
	background-color: #8E563E;
}

.trainer {
	background-color: #303B49;
}

.trainer:hover {
	background-color: #202A36;
}

.footer {
	color: #96918A;
	font-size: 12px;
	margin-top: 25px;
}
</style>
</head>

<body>

	<div class="container">

		

		<h1>Attendance Management System</h1>

		<p class="subtitle">Attendance & Makeup Request Portal</p>

		<hr>

		<h2>Welcome Back</h2>

		<p class="description">Choose your account type to continue</p>

		<a href="studentLogin.jsp" class="login-btn student"> Continue as
			Student </a> <a href="trainerLogin.jsp" class="login-btn trainer">
			Continue as Trainer </a>

		<p class="footer">Training Session Attendance System</p>

	</div>

</body>
</html>