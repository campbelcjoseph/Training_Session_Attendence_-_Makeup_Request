package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.AttendanceDAO;
import com.model.Student;
import com.model.Trainer;

@WebServlet("/TrainerAttendanceServlet")
public class TrainerAttendanceServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        // Check trainer login
        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("trainer") == null) {

            response.sendRedirect("trainerLogin.jsp");
            return;
        }

        // Get trainer from session
        Trainer trainer = (Trainer) session.getAttribute("trainer");

        // Get session ID from URL
        String sessionIdParam = request.getParameter("sessionId");

        if (sessionIdParam == null || sessionIdParam.isEmpty()) {

            response.sendRedirect("TrainerScheduleServlet");
            return;
        }

        int sessionId = Integer.parseInt(sessionIdParam);

        // Create DAO object
        AttendanceDAO dao = new AttendanceDAO();

        // Get students belonging to this session's batch
        List<Student> students =
                dao.getStudentsBySession(sessionId);

        // Send data to JSP
        request.setAttribute("students", students);
        request.setAttribute("sessionId", sessionId);
        request.setAttribute("trainer", trainer);

        // Open attendance JSP
        request.getRequestDispatcher("trainerAttendance.jsp")
               .forward(request, response);
    }
}