package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.StudentLoginDAO;
import com.model.Student;

@WebServlet("/StudentLoginServlet")
public class StudentLoginServlet extends HttpServlet {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// Read values from studentLogin.jsp form

		String email = request.getParameter("email");
		String password = request.getParameter("password");
		// Create DAO object
		StudentLoginDAO dao = new StudentLoginDAO();

		// Validate student
		Student student = dao.validateStudent(email, password);

		if (student != null) {

			// Create session
			HttpSession session = request.getSession();

			// Store student object in session
			session.setAttribute("student", student);

			// Redirect to dashboard
			response.sendRedirect("studentDashboard.jsp");

		} else {

			// Login failed
			response.sendRedirect("studentLogin.jsp?error=invalid");

		}
	}
}