
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ page import="java.util.List" %>
<%@ page import="com.model.Batch" %>

<%
if (session.getAttribute("trainer") == null) {
    response.sendRedirect("trainerLogin.jsp");
    return;
}

List<Batch> batches =
    (List<Batch>) request.getAttribute("batches");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>My Batches</title>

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
    margin-bottom: 30px;
}

.batch-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 25px;
}

.batch-card {
    background: white;
    padding: 30px;
    border: 1px solid #E8E4DC;
    border-radius: 12px;
    transition: 0.3s;
}

.batch-card:hover {
    transform: translateY(-4px);
    border-color: #A66B50;
}

.batch-card h3 {
    color: #A66B50;
    margin-top: 0;
}

.batch-card p {
    margin: 10px 0;
}

.view-button, .back-button {
    display: inline-block;
    margin-top: 15px;
    padding: 11px 20px;
    background: #A66B50;
    color: white;
    text-decoration: none;
    border-radius: 7px;
    border: none;
}

.view-button:hover, .back-button:hover {
    background: #8E563E;
}

.empty {
    background: white;
    padding: 25px;
    border-radius: 10px;
    text-align: center;
}

@media (max-width: 650px) {
    .header {
        padding: 18px 20px;
    }

    .batch-grid {
        grid-template-columns: 1fr;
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

    <h1>My Batches</h1>

    <p class="subtitle">
        View the batches assigned to you and their students.
    </p>

    <% if (batches != null && !batches.isEmpty()) { %>

        <div class="batch-grid">

        <% for (Batch batch : batches) { %>

            <div class="batch-card">

                <h3><%= batch.getBatchName() %></h3>

                <p>
                    <strong>Batch ID:</strong>
                    <%= batch.getBatchId() %>
                </p>

                <p>
                    <strong>Course:</strong>
                    <%= batch.getCourseName() %>
                </p>

                <a class="view-button"
                   href="TrainerStudentsServlet?batchId=<%= batch.getBatchId() %>">
                    View Students
                </a>

            </div>

        <% } %>

        </div>

    <% } else { %>

        <div class="empty">
            <h3>No batches assigned</h3>
            <p>You currently have no training batches.</p>
        </div>

    <% } %>

    <a href="trainerDashboard.jsp" class="back-button">
        Back to Dashboard
    </a>

</div>

</body>
</html>
