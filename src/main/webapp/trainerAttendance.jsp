<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ page import="java.util.List" %>
<%@ page import="com.model.Student" %>

<%
if (session.getAttribute("trainer") == null) {
    response.sendRedirect("trainerLogin.jsp");
    return;
}

List<Student> students =
    (List<Student>) request.getAttribute("students");

Integer sessionId =
    (Integer) request.getAttribute("sessionId");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="ISO-8859-1">

<title>Mark Attendance</title>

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
    margin-bottom: 8px;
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

th,
td {
    padding: 15px;
    text-align: left;
    border-bottom: 1px solid #E8E4DC;
}

th {
    background-color: #F5F3EF;
    color: #A66B50;
}

select {
    padding: 8px 12px;
    border: 1px solid #D8D2CA;
    border-radius: 5px;
}

.save-button {
    margin-top: 25px;
    padding: 12px 25px;
    background-color: #A66B50;
    color: white;
    border: none;
    border-radius: 7px;
    font-weight: bold;
    cursor: pointer;
}

.save-button:hover {
    background-color: #8E563E;
}

.back {
    display: inline-block;
    margin-top: 15px;
    padding: 11px 22px;
    background-color: #303B49;
    color: white;
    text-decoration: none;
    border-radius: 7px;
}

.back:hover {
    background-color: #222A34;
}

.empty {
    text-align: center;
    color: #777;
    padding: 25px;
}

</style>

</head>

<body>

<div class="header">
    <h2>Training Management</h2>
</div>

<div class="container">

    <h1>Mark Attendance</h1>

    <p class="subtitle">
        Select attendance status for each student.
    </p>

    <div class="table-container">

        <form action="SaveAttendanceServlet" method="post">

            <input type="hidden"
                   name="sessionId"
                   value="<%= sessionId %>">

            <table>

                <tr>
                    <th>Student ID</th>
                    <th>Student Name</th>
                    <th>Email</th>
                    <th>Attendance</th>
                </tr>

                <%
                if (students != null && !students.isEmpty()) {

                    for (Student student : students) {
                %>

                <tr>

                    <td>
                        <%= student.getStudentId() %>
                    </td>

                    <td>
                        <%= student.getStudentName() %>
                    </td>

                    <td>
                        <%= student.getEmail() %>
                    </td>

                    <td>

                        <select name="status_<%= student.getStudentId() %>">

                            <option value="Present">
                                Present
                            </option>

                            <option value="Absent">
                                Absent
                            </option>

                        </select>

                    </td>

                </tr>

                <%
                    }

                } else {
                %>

                <tr>

                    <td colspan="4" class="empty">
                        No students found for this session.
                    </td>

                </tr>

                <%
                }
                %>

            </table>

            <%
            if (students != null && !students.isEmpty()) {
            %>

            <button type="submit" class="save-button">
                Save Attendance
            </button>

            <%
            }
            %>

        </form>

        <br>

        <a href="TrainerScheduleServlet" class="back">
            Back to Schedule
        </a>

    </div>

</div>

</body>

</html>