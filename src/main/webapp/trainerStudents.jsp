
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ page import="java.util.List" %>
<%@ page import="com.model.Student" %>
<%@ page import="com.model.Batch" %>

<%
if (session.getAttribute("trainer") == null) {
    response.sendRedirect("trainerLogin.jsp");
    return;
}

List<Student> students =
    (List<Student>) request.getAttribute("students");

Batch selectedBatch =
    (Batch) request.getAttribute("selectedBatch");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Students in Batch</title>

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
    margin: 45px auto;
    padding: 20px;
}

h1 {
    margin-bottom: 10px;
}

.subtitle {
    color: #777;
    margin-bottom: 25px;
}

.batch-info {
    background: white;
    padding: 20px;
    border-radius: 10px;
    border: 1px solid #E8E4DC;
    margin-bottom: 25px;
}

.table-container {
    background: white;
    border-radius: 10px;
    overflow-x: auto;
    border: 1px solid #E8E4DC;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 550px;
}

th, td {
    padding: 16px;
    text-align: left;
    border-bottom: 1px solid #E8E4DC;
}

th {
    background: #A66B50;
    color: white;
}

tr:hover {
    background: #F5F3EF;
}

.empty {
    background: white;
    padding: 25px;
    text-align: center;
    border-radius: 10px;
}

.back-button {
    display: inline-block;
    margin-top: 25px;
    padding: 11px 20px;
    background: #A66B50;
    color: white;
    text-decoration: none;
    border-radius: 7px;
}

.back-button:hover {
    background: #8E563E;
}

@media (max-width: 650px) {
    .header {
        padding: 18px 20px;
    }

    .container {
        margin: 25px auto;
    }
}
</style>

</head>

<body>

<div class="header">
    <h2>Training Management</h2>
</div>

<div class="container">

    <% if (selectedBatch != null) { %>

        <h1><%= selectedBatch.getBatchName() %></h1>

        <p class="subtitle">
            Students belonging to this batch.
        </p>

        <div class="batch-info">

            <p>
                <strong>Batch ID:</strong>
                <%= selectedBatch.getBatchId() %>
            </p>

            <p>
                <strong>Course:</strong>
                <%= selectedBatch.getCourseName() %>
            </p>

            <p>
                <strong>Total Students:</strong>
                <%= students != null ? students.size() : 0 %>
            </p>

        </div>

        <% if (students != null && !students.isEmpty()) { %>

            <div class="table-container">

                <table>

                    <tr>
                        <th>Student ID</th>
                        <th>Student Name</th>
                        <th>Email</th>
                    </tr>

                    <% for (Student student : students) { %>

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

                        </tr>

                    <% } %>

                </table>

            </div>

        <% } else { %>

            <div class="empty">
                <h3>No students found</h3>
                <p>There are currently no students in this batch.</p>
            </div>

        <% } %>

    <% } else { %>

        <div class="empty">
            <h3>Batch information unavailable</h3>
            <p>Please select a batch again.</p>
        </div>

    <% } %>

    <a href="TrainerBatchesServlet" class="back-button">
        Back to Batches
    </a>

</div>

</body>
</html>
