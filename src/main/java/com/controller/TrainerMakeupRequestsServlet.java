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

@WebServlet("/TrainerMakeupRequestsServlet")
public class TrainerMakeupRequestsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        // Check whether trainer is logged in
        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("trainer") == null) {

            response.sendRedirect("trainerLogin.jsp");
            return;
        }

        // Create DAO object
        MakeupRequestDAO dao = new MakeupRequestDAO();

        // Get all makeup requests
        List<MakeupRequest> requests =
                dao.getAllMakeupRequests();

        // Send request list to JSP
        request.setAttribute("requests", requests);

        // Forward to JSP
        request.getRequestDispatcher("trainerMakeupRequests.jsp")
               .forward(request, response);
    }
}