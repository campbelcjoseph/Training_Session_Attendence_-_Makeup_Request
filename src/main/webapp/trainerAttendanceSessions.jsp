
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ page import="java.util.List" %>
<%@ page import="com.model.TrainingSession" %>

<%
if (session.getAttribute("trainer") == null) {
    response.sendRedirect("trainerLogin.jsp");
    return;
}

List<TrainingSession> sessions =
    (List<TrainingSession>) request.getAttribute("sessions");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="ISO-8859-1">

<title>Select Session for Attendance</title>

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
}

.header h2 {
    margin: 0;
    color: #A66B50;
}

.container {
    max-width: 1100px;
    margin: 40px auto;
    padding: 20px;
}

h1 {
    margin-bottom: 10px;
}

.subtitle {
    color: #777;
    margin-bottom: 30px;
}

.table-container {
    background-color: white;
    padding: 25px;
    border: 1px solid #E8E4DC;
    border-radius: 12px;
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 15px;
    text-align: left;
    border-bottom: 1px solid #E8E4DC;
}

th {
    background-color: #F5F3EF;
    color: #A66B50;
}

tr:hover {
    background-color: #FAF7F4;
}

.attendance-button {
    display: inline-block;
    padding: 9px 15px;
    background-color: #A66B50;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    font-weight: bold;
}

.attendance-button:hover {
    background-color: #8E563E;
}

.back {
    display: inline-block;
    margin-top: 25px;
    padding: 11px 22px;
    background-color: #303B49;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    font-weight: bold;
}

.back:hover {
    background-color: #222A34;
}

.empty {
    text-align: center;
    color: #777;
    padding: 25px;
}

@media (max-width: 650px) {
    .header {
        padding: 18px 20px;
    }

    .container {
        margin: 20px auto;
    }

    th, td {
        padding: 10px;
    }
}

</style>

</head>

<body>

<div class="header">
    <h2>Training Management</h2>
</div>

<div class="container">

    <h1>Select Training Session</h1>

    <p class="subtitle">
        Select a session to mark attendance for its students.
    </p>

    <div class="table-container">

        <table>

            <tr>
                <th>Session ID</th>
                <th>Batch Name</th>
                <th>Topic</th>
                <th>Session Date</th>
                <th>Action</th>
            </tr>

            <%
            if (sessions != null && !sessions.isEmpty()) {

                for (TrainingSession training : sessions) {
            %>

            <tr>

                <td>
                    <%= training.getSessionId() %>
                </td>

                <td>
                    <%= training.getBatchName() %>
                </td>

                <td>
                    <%= training.getTopic() %>
                </td>

                <td>
                    <%= training.getSessionDate() %>
                </td>

                <td>

                    <a class="attendance-button"
                       href="TrainerAttendanceServlet?sessionId=<%= training.getSessionId() %>">
                        Select Session
                    </a>

                </td>

            </tr>

            <%
                }

            } else {
            %>

            <tr>

                <td colspan="5" class="empty">
                    No training sessions assigned to you yet.
                </td>

            </tr>

            <%
            }
            %>

        </table>

    </div>

    <a href="trainerDashboard.jsp" class="back">
        Back to Dashboard
    </a>

</div>

</body>

</html>
