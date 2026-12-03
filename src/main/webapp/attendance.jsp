<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List"%>
<%@ page import="com.model.Student"%>
<%@ page import="com.model.Attendance"%>

<%
    if (session.getAttribute("student") == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    Student student = (Student) session.getAttribute("student");

    List<Attendance> attendanceList =
        (List<Attendance>) request.getAttribute("attendanceList");
    int totalSessions = (Integer) request.getAttribute("totalSessions");
    int presentCount = (Integer) request.getAttribute("presentCount");
    int absentCount = (Integer) request.getAttribute("absentCount");
    double percentage = (Double) request.getAttribute("percentage");
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>My Attendance</title>
<style>

    body {
        margin: 0;
        padding: 0;
        background-color: #F5F3EF;
        font-family: Arial, sans-serif;
        color: #303B49;
    }

    .container {
        width: 85%;
        max-width: 1100px;
        margin: 50px auto;
        padding: 35px;
        background-color: white;
        border-radius: 12px;
    }

    h1 {
        color: #303B49;
        margin-bottom: 10px;
    }

    .subtitle {
        color: #777;
        margin-bottom: 30px;
    }

    /* Attendance Summary */

    .summary-container {
        display: flex;
        justify-content: space-between;
        gap: 20px;
        margin-bottom: 35px;
    }

    .summary-card {
        background-color: #FFFFFF;
        border: 1px solid #E8E4DC;
        border-radius: 10px;
        padding: 20px;
        flex: 1;
        text-align: center;
    }

    .summary-card h3 {
        color: #303B49;
        font-size: 15px;
        margin-bottom: 15px;
    }

    .summary-card h2 {
        color: #A66B50;
        font-size: 28px;
        margin: 0;
    }

    /* Attendance Table */

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }

    th {
        background-color: #303B49;
        color: white;
        padding: 14px;
        text-align: left;
    }

    td {
        padding: 14px;
        border-bottom: 1px solid #E8E4DC;
    }

    tr:hover {
        background-color: #F5F3EF;
    }

    .present {
        color: green;
        font-weight: bold;
    }

    .absent {
        color: #A66B50;
        font-weight: bold;
    }

    .no-record {
        text-align: center;
        padding: 25px;
        color: #777;
    }

    .back-link {
        display: inline-block;
        margin-top: 25px;
        color: #A66B50;
        text-decoration: none;
        font-weight: bold;
    }

    .back-link:hover {
        text-decoration: underline;
    }

    @media (max-width: 750px) {
        .summary-container {
            flex-direction: column;
        }

        .container {
            width: 90%;
            padding: 20px;
            box-sizing: border-box;
        }

        table {
            font-size: 13px;
        }
    }

</style>

</head>
<body>

    <div class="container">

        <h1>My Attendance</h1>

        <p class="subtitle">
            View your attendance summary and session records.
        </p>


        <!-- Attendance Summary -->

        <div class="summary-container">

            <div class="summary-card">
                <h3>Total Sessions</h3>
                <h2><%= totalSessions %></h2>
            </div>

            <div class="summary-card">
                <h3>Present</h3>
                <h2><%= presentCount %></h2>
            </div>

            <div class="summary-card">
                <h3>Absent</h3>
                <h2><%= absentCount %></h2>
            </div>

            <div class="summary-card">
                <h3>Attendance Percentage</h3>
                <h2><%= String.format("%.2f", percentage) %>%</h2>
            </div>

        </div>


        <!-- Attendance Records -->

        <h2>Attendance Records</h2>

        <table>

            <tr>
                <th>Date</th>
                <th>Session / Topic</th>
                <th>Attendance Status</th>
            </tr>

            <%
                if (attendanceList != null && !attendanceList.isEmpty()) {

                    for (Attendance attendance : attendanceList) {
            %>

            <tr>

                <td>
                    <%= attendance.getAttendanceDate() %>
                </td>

                <td>
                    <%= attendance.getTopic() %>
                </td>

                <td>

                    <%
                        if (attendance.getAttendanceStatus().equalsIgnoreCase("Present")) {
                    %>

                        <span class="present">Present</span>

                    <%
                        } else {
                    %>

                        <span class="absent">Absent</span>

                    <%
                        }
                    %>

                </td>

            </tr>

            <%
                    }

                } else {
            %>

            <tr>
                <td colspan="3" class="no-record">
                    No attendance records available.
                </td>
            </tr>

            <%
                }
            %>

        </table>


        <a href="studentDashboard.jsp" class="back-link">
            Back to Dashboard
        </a>

    </div>

</body>

</html>