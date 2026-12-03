package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.MakeupRequestDAO;

@WebServlet("/UpdateMakeupRequestServlet")
public class UpdateMakeupRequestServlet extends HttpServlet {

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

        // Get form values
        String requestIdParam = request.getParameter("requestId");
        String status = request.getParameter("status");
        String trainerNote = request.getParameter("trainerNote");

        if (requestIdParam == null || status == null ||
            trainerNote == null ||
            requestIdParam.trim().isEmpty()) {

            response.sendRedirect("TrainerMakeupRequestsServlet");
            return;
        }

        int requestId = Integer.parseInt(requestIdParam);

        // Update database
        MakeupRequestDAO dao = new MakeupRequestDAO();

        boolean updated = dao.updateMakeupRequestStatus(
                requestId, status, trainerNote);

        // Return to makeup requests page
        if (updated) {
            response.sendRedirect("TrainerMakeupRequestsServlet?updated=1");
        } else {
            response.sendRedirect("TrainerMakeupRequestsServlet?error=1");
        }
    }
}