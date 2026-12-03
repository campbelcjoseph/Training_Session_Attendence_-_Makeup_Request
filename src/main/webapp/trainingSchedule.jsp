<%@ page language="java"
    contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ page import="java.util.List" %>
<%@ page import="com.model.TrainingSession" %>
<%@ page import="com.model.Student" %>

<%
    Student student = (Student) session.getAttribute("student");

    if (student == null) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }

    List<TrainingSession> sessions =
        (List<TrainingSession>) request.getAttribute("sessions");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="ISO-8859-1">

<title>Training Schedule</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #F5F3EF;
    color: #303B49;
}

header {
    background: white;
    padding: 20px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

header h2 {
    color: #A66B50;
}

.logout {
    background: #A66B50;
    color: white;
    padding: 10px 18px;
    text-decoration: none;
    border-radius: 6px;
}

.logout:hover {
    background: #87543e;
}

.container {
    max-width: 1100px;
    margin: 40px auto;
    padding: 20px;
}

h1 {
    margin-bottom: 10px;
}

.description {
    color: #777;
    margin-bottom: 25px;
}

.table-container {
    background: white;
    padding: 20px;
    border-radius: 10px;
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th,
td {
    padding: 14px;
    border-bottom: 1px solid #eee;
    text-align: left;
}

th {
    background: #A66B50;
    color: white;
}

tr:hover {
    background: #faf7f4;
}

.makeup {
    color: #A66B50;
    font-weight: bold;
}

.regular {
    color: #303B49;
}

.back-button {
    display: inline-block;
    margin-top: 25px;
    background: #303B49;
    color: white;
    padding: 11px 20px;
    text-decoration: none;
    border-radius: 6px;
}

.back-button:hover {
    background: #A66B50;
}

.empty {
    text-align: center;
    padding: 25px;
    color: #777;
}

@media(max-width: 650px) {

    header {
        padding: 18px 5%;
    }

    .container {
        margin: 20px auto;
        padding: 12px;
    }

}

</style>

</head>

<body>

<header>

    <h2>Training Management</h2>

    <a href="StudentLogoutServlet" class="logout">
        Logout
    </a>

</header>


<div class="container">

    <h1>Training Schedule</h1>

    <p class="description">
        View your regular training sessions and approved makeup sessions.
    </p>


    <div class="table-container">

        <table>

            <tr>

                <th>Session ID</th>

                <th>Topic</th>

                <th>Trainer</th>

                <th>Session Date</th>

                <th>Session Type</th>

            </tr>


            <%
                if (sessions != null && !sessions.isEmpty()) {

                    for (TrainingSession training : sessions) {

                        boolean isMakeup =
                            training.getTopic() != null &&
                            training.getTopic().contains("(Makeup Session)");
            %>

            <tr>

                <td>
                    <%= training.getSessionId() %>
                </td>

                <td>
                    <%= training.getTopic() %>
                </td>

                <td>
                    <%= training.getTrainerName() %>
                </td>

                <td>
                    <%= training.getSessionDate() %>
                </td>

                <td>

                    <% if (isMakeup) { %>

                        <span class="makeup">
                            Makeup Session
                        </span>

                    <% } else { %>

                        <span class="regular">
                            Regular Session
                        </span>

                    <% } %>

                </td>

            </tr>

            <%
                    }

                } else {
            %>

            <tr>

                <td colspan="5" class="empty">
                    No training sessions available.
                </td>

            </tr>

            <%
                }
            %>

        </table>

    </div>


    <a href="studentDashboard.jsp" class="back-button">
        Back to Dashboard
    </a>

</div>

</body>
</html>