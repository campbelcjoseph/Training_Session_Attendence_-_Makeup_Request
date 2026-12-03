<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.MakeupRequest" %>
<%@ page import="com.model.Student" %>

<%
if (session.getAttribute("student") == null) {
    response.sendRedirect("studentLogin.jsp");
    return;
}

Student student =
        (Student) session.getAttribute("student");

List<MakeupRequest> requests =
        (List<MakeupRequest>) request.getAttribute("requests");
%>

<!DOCTYPE html>
<html>

<head>

    <title>My Makeup Requests</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            background-color: #F5F3EF;
            margin: 0;
            padding: 40px;
        }

        .container {
            max-width: 1000px;
            margin: auto;
        }

        h1 {
            color: #303B49;
        }

        .welcome {
            color: #555;
            margin-bottom: 25px;
        }

        .card {
            background-color: white;
            border: 1px solid #E8E4DC;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
        }

        .row {
            margin-bottom: 10px;
        }

        .label {
            font-weight: bold;
            color: #303B49;
        }

        .status {
            font-weight: bold;
        }

        .pending {
            color: #D68910;
        }

        .approved {
            color: green;
        }

        .rejected {
            color: red;
        }

        .back-button {
            display: inline-block;
            margin-bottom: 25px;
            padding: 10px 18px;
            background-color: #A66B50;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }

        .empty {
            background-color: white;
            padding: 25px;
            border-radius: 10px;
            border: 1px solid #E8E4DC;
        }

    </style>

</head>

<body>

<div class="container">

    <a href="studentDashboard.jsp" class="back-button">
        Back to Dashboard
    </a>

    <h1>My Makeup Requests</h1>

    <p class="welcome">
        Welcome, <%= student.getStudentName() %>
    </p>


    <%
    if (requests == null || requests.isEmpty()) {
    %>

        <div class="empty">
            <p>You have not submitted any makeup requests yet.</p>
        </div>

    <%
    } else {
    %>

        <%
        for (MakeupRequest requestItem : requests) {
        %>

            <div class="card">

                <div class="row">
                    <span class="label">Request ID:</span>
                    <%= requestItem.getRequestId() %>
                </div>

                <div class="row">
                    <span class="label">Session ID:</span>
                    <%= requestItem.getSessionId() %>
                </div>

                <div class="row">
                    <span class="label">Reason:</span>
                    <%= requestItem.getReason() %>
                </div>

                <div class="row">
                    <span class="label">Preferred Date:</span>
                    <%= requestItem.getPreferredDate() %>
                </div>

                <div class="row">
                    <span class="label">Status:</span>

                    <%
                    String status = requestItem.getStatus();

                    if ("Pending".equalsIgnoreCase(status)) {
                    %>

                        <span class="status pending">
                            Pending
                        </span>

                    <%
                    } else if ("Approved".equalsIgnoreCase(status)) {
                    %>

                        <span class="status approved">
                            Approved
                        </span>

                    <%
                    } else if ("Rejected".equalsIgnoreCase(status)) {
                    %>

                        <span class="status rejected">
                            Rejected
                        </span>

                    <%
                    } else {
                    %>

                        <span class="status">
                            <%= status %>
                        </span>

                    <%
                    }
                    %>

                </div>

                <div class="row">
                    <span class="label">Trainer Note:</span>

                    <%
                    if (requestItem.getTrainerNote() == null ||
                        requestItem.getTrainerNote().trim().isEmpty()) {
                    %>

                        No trainer note yet.

                    <%
                    } else {
                    %>

                        <%= requestItem.getTrainerNote() %>

                    <%
                    }
                    %>

                </div>

            </div>

        <%
        }
        %>

    <%
    }
    %>

</div>

</body>

</html>