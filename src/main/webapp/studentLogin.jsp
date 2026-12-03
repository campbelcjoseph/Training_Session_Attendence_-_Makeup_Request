
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student Login</title>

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
	width: 400px;
	padding: 40px 35px;
	border: 1px solid #E8E4DC;
	border-radius: 15px;
}

h1 {
	color: #252525;
	text-align: center;
	font-size: 26px;
	margin-bottom: 8px;
}

.subtitle {
	color: #77736D;
	text-align: center;
	font-size: 14px;
	margin-bottom: 30px;
}

label {
	display: block;
	color: #444444;
	font-size: 14px;
	font-weight: bold;
	margin-bottom: 8px;
}

input {
	width: 100%;
	padding: 12px;
	margin-bottom: 20px;
	border: 1px solid #D8D4CC;
	border-radius: 6px;
	font-size: 14px;
	outline: none;
}

input:focus {
	border-color: #A66B50;
}

.login-btn {
	width: 100%;
	padding: 14px;
	background-color: #A66B50;
	color: white;
	border: none;
	border-radius: 7px;
	font-size: 15px;
	font-weight: bold;
	cursor: pointer;
	transition: 0.3s;
}

.login-btn:hover {
	background-color: #8E563E;
}

.back-link {
	display: block;
	width: 100%;
	text-align: center;
	margin-top: 15px;
	padding: 14px;
	background-color: #F5EAE4;
	color: #A66B50;
	font-size: 15px;
	font-weight: bold;
	text-decoration: none;
	border-radius: 7px;
	transition: 0.3s;
}

.back-link:hover {
	background-color: #EBD8CC;
	color: #8E563E;
}

/* Invalid login message */
.error-message {
	background-color: #FCE8E6;
	color: #B3261E;
	border: 1px solid #E6B8B5;
	padding: 12px;
	border-radius: 8px;
	text-align: center;
	font-size: 14px;
	margin-bottom: 20px;
}
</style>
</head>

<body>

	<div class="container">

		<h1>Student Login</h1>

		<p class="subtitle">Welcome! Please log in to continue.</p>

		<%
		String error = request.getParameter("error");

		if ("invalid".equals(error)) {
		%>

		<p class="error-message">Invalid email or password. Please try
			again.</p>

		<%
		}
		%>

		<form action="StudentLoginServlet" method="post">

			<label>Email Address</label> <input type="email" name="email"
				placeholder="Enter your email" required> <label>Password</label>

			<input type="password" name="password"
				placeholder="Enter your password" required>

			<button type="submit" class="login-btn">Login</button>

		</form>

		<a href="index.jsp" class="back-link"> Back to Welcome Page </a>

	</div>

</body>
</html>
