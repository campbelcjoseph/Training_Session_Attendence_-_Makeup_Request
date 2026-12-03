package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.TrainingScheduleDAO;
import com.model.Student;
import com.model.TrainingSession;

@WebServlet("/TrainingScheduleServlet")
public class TrainingScheduleServlet extends HttpServlet {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		HttpSession session = request.getSession(false);

		Student student = null;

		if (session != null) {
			student = (Student) session.getAttribute("student");

		}

		if (student == null) {
			response.sendRedirect("studentLogin.jsp");
			return;
		}

		int batchId = student.getBatchId();

		TrainingScheduleDAO dao = new TrainingScheduleDAO();
		List<TrainingSession> sessions = dao.getSessionsByBatch(batchId);
		
		System.out.println("Student Name: " + student.getStudentName());
		System.out.println("Batch ID: " + batchId);
		System.out.println("Number of sessions: " + sessions.size());
		// Send sessions to JSP
		request.setAttribute("sessions", sessions);

		// Forward request to JSP
		request.getRequestDispatcher("trainingSchedule.jsp").forward(request, response);

	}

}
