package com.controller;

import java.io.IOException;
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

@WebServlet("/MakeupRequestHistoryServlet")
public class MakeupRequestHistoryServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        // 1. Check login session
        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("student") == null) {

            response.sendRedirect("studentLogin.jsp");
            return;
        }

        // 2. Get logged-in student
        Student student =
                (Student) session.getAttribute("student");

        // 3. Get student ID from session
        int studentId = student.getStudentId();

        // 4. Create DAO
        MakeupRequestDAO dao =
                new MakeupRequestDAO();

        // 5. Get student's requests
        List<MakeupRequest> requests =
                dao.getStudentRequests(studentId);

        // 6. Put requests into request scope
        request.setAttribute("requests", requests);

        // 7. Forward to JSP
        request.getRequestDispatcher("makeupRequestHistory.jsp")
               .forward(request, response);
    }
}