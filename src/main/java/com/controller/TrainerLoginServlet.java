
package com.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.TrainerLoginDAO;
import com.model.Trainer;

@WebServlet("/TrainerLoginServlet")
public class TrainerLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        TrainerLoginDAO dao = new TrainerLoginDAO();

        Trainer trainer = dao.validateTrainer(email, password);

        if (trainer != null) {

            HttpSession session = request.getSession();

            session.setAttribute("trainer", trainer);

            response.sendRedirect("trainerDashboard.jsp");

        } else {

            response.sendRedirect("trainerLogin.jsp?error=1");
        }
    }
}
