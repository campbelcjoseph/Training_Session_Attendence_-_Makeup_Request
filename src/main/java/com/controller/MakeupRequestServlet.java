package com.controller;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.MakeupRequestDAO;
import com.model.MakeupRequest;
import com.model.Student;
import com.model.TrainingSession;

@WebServlet("/MakeupRequestServlet")
public class MakeupRequestServlet extends HttpServlet {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("student") == null) {
			response.sendRedirect("studentLogin.jsp");
			return;

		}

		Student student = (Student) session.getAttribute("student");

		int studentId = student.getStudentId();

		MakeupRequestDAO dao = new MakeupRequestDAO();

		List<TrainingSession> absentSessions = dao.getAbsentSessions(studentId);
		System.out.println("Student ID: " + studentId);

		System.out.println("Absent sessions found: " + absentSessions.size());

		request.setAttribute("absentSessions", absentSessions);

		request.getRequestDispatcher("makeupRequest.jsp").forward(request, response);

	}

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// 1. Check whether student is logged in
		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("student") == null) {

			response.sendRedirect("studentLogin.jsp");
			return;
		}
		Student student = (Student) session.getAttribute("student");

		// 3. Get student ID
		int studentId = student.getStudentId();

		String sessionId = request.getParameter("sessionId");
		String reason = request.getParameter("reason");
		String preferredDate = request.getParameter("preferredDate");

		try {

			// 5. Create MakeupRequest object
			MakeupRequest makeup = new MakeupRequest();

			makeup.setStudentId(studentId);
			makeup.setSessionId(Integer.parseInt(sessionId));
			makeup.setReason(reason);
			makeup.setPreferredDate(Date.valueOf(preferredDate));

			// 6. Create DAO object
			MakeupRequestDAO dao = new MakeupRequestDAO();

			// 7. Check whether request already exists
			boolean exists = dao.isRequestExists(studentId,
			                                    Integer.parseInt(sessionId));

			if (exists) {

			    response.sendRedirect("MakeupRequestServlet?duplicate=1");
			    return;
			}

			// 8. Save request using DAO
			boolean result = dao.saveMakeupRequest(makeup);
			// 8. Redirect based on result
			if (result) {
				response.sendRedirect("MakeupRequestServlet?success=1");
			} else {
				response.sendRedirect("MakeupRequestServlet?error=1");
			}

		} catch (Exception e) {

			e.printStackTrace();
			response.sendRedirect("MakeupRequestServlet?error=1");
		}
	}
}
