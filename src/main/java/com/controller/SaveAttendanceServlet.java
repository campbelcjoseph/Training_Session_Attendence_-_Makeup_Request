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

@WebServlet("/SaveAttendanceServlet")
public class SaveAttendanceServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // Check trainer login
        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("trainer") == null) {

            response.sendRedirect("trainerLogin.jsp");
            return;
        }

        // Get trainer
        Trainer trainer =
                (Trainer) session.getAttribute("trainer");

        // Get selected session ID
        String sessionIdParam =
                request.getParameter("sessionId");

        if (sessionIdParam == null ||
            sessionIdParam.isEmpty()) {

            response.sendRedirect("TrainerScheduleServlet");
            return;
        }

        int sessionId = Integer.parseInt(sessionIdParam);

        // Create DAO
        AttendanceDAO dao = new AttendanceDAO();

        // Get students belonging to this session
        List<Student> students =
                dao.getStudentsBySession(sessionId);

        // Save attendance for every student
        for (Student student : students) {

            int studentId = student.getStudentId();

            String status =
                    request.getParameter(
                            "status_" + studentId);

            if (status != null && !status.isEmpty()) {

                dao.saveAttendance(
                        sessionId,
                        studentId,
                        status);
            }
        }

        // Go back to trainer schedule
        response.sendRedirect("TrainerAttendanceSessionsServlet");
    }
}