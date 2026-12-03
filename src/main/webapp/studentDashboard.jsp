<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@ page import="com.model.Student"%>

<%
if (session.getAttribute("student") == null) {
	response.sendRedirect("studentLogin.jsp");
	return;
}

Student student = (Student) session.getAttribute("student");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student Dashboard</title>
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

/* Header */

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

/* Main container */

.container {
    max-width: 1100px;
    margin: 50px auto;
    padding: 20px;
}

/* Welcome section */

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

/* Dashboard cards */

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

/* Logout */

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

/* Responsive layout */

@media (max-width: 650px) {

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

	<!-- Header -->

    <div class="header">

        <h2>Training Management</h2>

        <a href="LogoutServlet" class="logout">Logout</a>

    </div>


    <!-- Dashboard content -->

    <div class="container">

        <div class="welcome">

            <h1>Welcome, <%= student.getStudentName() %>!</h1>

            <p>Welcome to your student dashboard. Manage your training activities here.</p>

        </div>


        <!-- Dashboard options -->

        <div class="dashboard-grid">

            <a href="TrainingScheduleServlet" class="card">

                <div class="icon"></div>

                <h3>Training Schedule</h3>

                <p>View your upcoming training sessions, topics and trainer details.</p>

            </a>


            <a href="AttendanceServlet" class="card">

                <div class="icon"></div>

                <h3>My Attendance</h3>

                <p>View your attendance records and overall attendance percentage.</p>

            </a>


            <a href="MakeupRequestServlet" class="card">

                <div class="icon"></div>

                <h3>Makeup Request</h3>

                <p>Submit a request for a makeup session if you missed a training session.</p>

            </a>


            <a href="MakeupRequestHistoryServlet" class="card">

                <div class="icon"></div>

                <h3>Request History</h3>

                <p>View your previous makeup requests and their approval status.</p>

            </a>

        </div>

    </div>

</body>
</html>