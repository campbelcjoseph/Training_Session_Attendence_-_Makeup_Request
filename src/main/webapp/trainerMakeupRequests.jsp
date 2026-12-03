<%@ page language="java"
    contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ page import="java.util.List" %>
<%@ page import="com.model.MakeupRequest" %>
<%@ page import="com.model.Trainer" %>

<%
    Trainer trainer = (Trainer) session.getAttribute("trainer");

    if (trainer == null) {
        response.sendRedirect("trainerLogin.jsp");
        return;
    }

    List<MakeupRequest> requests =
        (List<MakeupRequest>) request.getAttribute("requests");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Makeup Requests</title>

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

.container {
    max-width: 1200px;
    margin: 40px auto;
    padding: 20px;
}

.container h1 {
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
    min-width: 1050px;
}

th, td {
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

textarea {
    width: 150px;
    height: 55px;
    padding: 7px;
    border: 1px solid #ccc;
    border-radius: 5px;
    resize: vertical;
}

select {
    padding: 8px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

button {
    background: #A66B50;
    color: white;
    border: none;
    padding: 9px 14px;
    border-radius: 5px;
    cursor: pointer;
}

button:hover {
    background: #87543e;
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

    <a href="TrainerLogoutServlet" class="logout">
        Logout
    </a>

</header>


<div class="container">

    <h1>Makeup Session Requests</h1>

    <p class="description">
        Review student requests and update their status.
    </p>


    <div class="table-container">

        <table>

            <tr>
                <th>Request ID</th>
                <th>Student</th>
                <th>Batch</th>
                <th>Missed Topic</th>
                <th>Missed Date</th>
                <th>Reason</th>
                <th>Preferred Date</th>
                <th>Status</th>
                <th>Trainer Note</th>
                <th>Action</th>
            </tr>


            <%
                if (requests != null && !requests.isEmpty()) {

                    for (MakeupRequest mr : requests) {
            %>

            <tr>

                <td><%= mr.getRequestId() %></td>

                <td>
                    <%= mr.getStudentName() %>
                </td>

                <td>
                    <%= mr.getBatchName() %>
                </td>

                <td>
                    <%= mr.getTopic() %>
                </td>

                <td>
                    <%= mr.getSessionDate() %>
                </td>

                <td>
                    <%= mr.getReason() %>
                </td>

                <td>
                    <%= mr.getPreferredDate() %>
                </td>

                <td>
                    <%= mr.getStatus() %>
                </td>

                <td>
                    <%= mr.getTrainerNote() == null
                        ? "No note"
                        : mr.getTrainerNote() %>
                </td>

                <td>

                    <form action="UpdateMakeupRequestServlet"
                          method="post">

                        <input type="hidden"
                               name="requestId"
                               value="<%= mr.getRequestId() %>">

                        <select name="status" required>

                            <option value="Pending"
                                <%= "Pending".equals(mr.getStatus())
                                    ? "selected" : "" %>>
                                Pending
                            </option>

                            <option value="Approved">
                                Approve
                            </option>

                            <option value="Rejected">
                                Reject
                            </option>

                        </select>

                        <br><br>

                        <textarea name="trainerNote"
                            placeholder="Enter trainer note"><%= mr.getTrainerNote() == null
                                ? "" : mr.getTrainerNote() %></textarea>

                        <br><br>

                        <button type="submit">
                            Update
                        </button>

                    </form>

                </td>

            </tr>

            <%
                    }

                } else {
            %>

            <tr>
                <td colspan="10" class="empty">
                    No makeup requests available.
                </td>
            </tr>

            <%
                }
            %>

        </table>

    </div>


    <a href="trainerDashboard.jsp" class="back-button">
        Back to Dashboard
    </a>

</div>

</body>
</html>