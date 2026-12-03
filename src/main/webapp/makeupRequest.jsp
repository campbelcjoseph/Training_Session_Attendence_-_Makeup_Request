<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@ page import="java.util.List"%>
<%@ page import="com.model.TrainingSession"%>
<%@ page import="com.model.Student"%>

<%
if (session.getAttribute("student") == null) {
	response.sendRedirect("studentLogin.jsp");
	return;
}

Student student = (Student) session.getAttribute("student");

List<TrainingSession> absentSessions = (List<TrainingSession>) request.getAttribute("absentSessions");

%>

<%
String success = request.getParameter("success");
String error = request.getParameter("error");
String duplicate = request.getParameter("duplicate");

if ("1".equals(success)) {
%>
    <p style="color:green; font-weight:bold;">
        Makeup request submitted successfully!
    </p>
<%
}

if ("1".equals(error)) {
%>
    <p style="color:red; font-weight:bold;">
        Failed to submit makeup request. Please try again.
    </p>
<%
}

if ("1".equals(duplicate)) {
%>
    <p style="color:red; font-weight:bold;">
        You have already submitted a makeup request for this session.
    </p>
<%
}
%>


<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Makeup Request</title>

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
	max-width: 650px;
	margin: 50px auto;
	padding: 35px;
	background-color: white;
	border: 1px solid #E8E4DC;
	border-radius: 12px;
}

.new {
    display: inline-block;
    padding: 10px 20px;
    background-color: #303B49;
    color: white;
    text-decoration: none;
    border-radius: 6px;
    margin-bottom: 20px;
}

h1 {
	color: #303B49;
	margin-bottom: 10px;
}

.subtitle {
	color: #777;
	margin-bottom: 30px;
}

.form-group {
	margin-bottom: 22px;
}

label {
	display: block;
	margin-bottom: 8px;
	font-weight: bold;
}

select, textarea, input[type="date"] {
	width: 100%;
	padding: 12px;
	border: 1px solid #E8E4DC;
	border-radius: 6px;
	box-sizing: border-box;
	font-size: 15px;
}

textarea {
	resize: vertical;
	min-height: 100px;
}

.button-container {
	text-align: center;
	margin-top: 25px;
}

button {
	background-color: #A66B50;
	color: white;
	padding: 12px 25px;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	font-size: 15px;
}

button:hover {
	background-color: #89543D;
}

.back-link {
	display: block;
	margin-top: 20px;
	color: #A66B50;
	text-decoration: none;
	font-weight: bold;
}

.back-link:hover {
	text-decoration: underline;
}
</style>

</head>

<body>

	<div class="container">

		<h1>Makeup Session Request</h1>
		<p>Sessions received:
    <%= absentSessions == null ? "null" : absentSessions.size() %>
</p>

		<p class="subtitle">Submit a request for a session you were unable
			to attend.</p>
			
			<a href="MakeupRequestHistoryServlet" class="new">
    Review My Requests
</a>

		<form action="MakeupRequestServlet" method="post">

			<!-- Select Absent Session -->

			<div class="form-group">

				<label>Select Absent Session</label> <select name="sessionId"
					required>

					<option value="" disabled selected> Select an absent session</option>

					<%
					if (absentSessions != null && !absentSessions.isEmpty()) {
						for (TrainingSession training : absentSessions) {
					%>

					<option value="<%=training.getSessionId()%>">
						<%=training.getTopic()%> -
						<%=training.getSessionDate()%>
					</option>

					<%
					}
					} else {
					%>

					<option value="" disabled>No absent sessions available</option>

					<%
					}
					%>

				</select>
			</div>


			<!-- Reason for Absence -->

			<div class="form-group">

				<label>Reason for Absence</label>

				<textarea name="reason" placeholder="Enter your reason..." required></textarea>

			</div>


			<!-- Preferred Makeup Date -->

			<div class="form-group">

				<label>Preferred Makeup Date</label> <input type="date"
					name="preferredDate" required>

			</div>


			<!-- Centered Buttons -->

			<div class="button-container">

				<button type="submit">Submit Request</button>

				<a href="studentDashboard.jsp" class="back-link"> Back to
					Dashboard </a>

			</div>

		</form>

	</div>

</body>
</html>
