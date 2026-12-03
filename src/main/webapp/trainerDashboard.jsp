
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@ page import="com.model.Trainer"%>

<%
if (session.getAttribute("trainer") == null) {
	response.sendRedirect("trainerLogin.jsp");
	return;
}

Trainer trainer = (Trainer) session.getAttribute("trainer");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="ISO-8859-1">

<title>Trainer Dashboard</title>

<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: Arial, sans-serif;
	background-color: #F5F3EF;
	color: #303B49;
}

.header {
	background-color: white;
	padding: 20px 50px;
	border-bottom: 1px solid #E8E4DC;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.header h2 {
	margin: 0;
	color: #A66B50;
}

.container {
	max-width: 1100px;
	margin: 50px auto;
	padding: 20px;
}

.welcome {
	margin-bottom: 35px;
}

.welcome h1 {
	margin-bottom: 8px;
	font-size: 30px;
}

.welcome p {
	color: #777;
	font-size: 16px;
}

.dashboard-grid {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 25px;
}

.card h3 {
	margin-top: 0;
	font-size: 20px;
}

.card {
	background-color: white;
	padding: 30px;
	border: 1px solid #E8E4DC;
	border-radius: 12px;
	text-decoration: none;
	color: #303B49;
	transition: 0.3s;
}

.card:hover {
	background-color: #A66B50;
	color: white;
	border-color: #A66B50;
	transform: translateY(-4px);
}

.card:hover p {
	color: white;
}

.card .icon {
	font-size: 30px;
	margin-bottom: 15px;
}

.logout {
	text-decoration: none;
	background-color: #A66B50;
	color: white;
	padding: 11px 22px;
	border-radius: 7px;
	font-weight: bold;
}

.logout:hover {
	background-color: #8E563E;
}

@media ( max-width : 650px) {
	.header {
		padding: 18px 20px;
	}
	.container {
		margin: 25px auto;
	}
	.dashboard-grid {
		grid-template-columns: 1fr;
	}
	.welcome h1 {
		font-size: 25px;
	}
}
</style>

</head>

<body>

	<div class="header">

		<h2>Training Management</h2>

		<a href="TrainerLogoutServlet" class="logout"> Logout </a>

	</div>

	<div class="container">

		<div class="welcome">

			<h1>
				Welcome,
				<%=trainer.getTrainerName()%>!
			</h1>

			<p>Welcome to your trainer dashboard. Manage your training
				activities here.</p>

		</div>

		<div class="dashboard-grid">

			<!-- Training Schedule -->

			<a href="TrainerScheduleServlet" class="card">

				<div class="icon"></div>

				<h3>Training Schedule</h3>

				<p>View your assigned training sessions, topics and session
					dates.</p>

			</a>

			<!-- Mark Attendance -->

			<a href="TrainerAttendanceSessionsServlet" class="card">

				<div class="icon"></div>

				<h3>Mark Attendance</h3>

				<p>Select a training session and mark attendance for your
					students.</p>

			</a>

			<!-- Makeup Requests -->

			<a href="TrainerMakeupRequestsServlet" class="card">

				<div class="icon"></div>

				<h3>Makeup Requests</h3>

				<p>View student makeup requests and approve or reject their
					requests.</p>

			</a>

			<!-- Student Details -->

			<a href="TrainerBatchesServlet" class="card">

				<div class="icon"></div>

				<h3>Student Details</h3>

				<p>View the students belonging to your assigned batches.</p>

			</a>

		</div>

	</div>

</body>

</html>
