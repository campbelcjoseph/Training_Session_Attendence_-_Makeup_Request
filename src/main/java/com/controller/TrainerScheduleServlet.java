
package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.TrainerScheduleDAO;
import com.model.Trainer;
import com.model.TrainingSession;

@WebServlet("/TrainerScheduleServlet")
public class TrainerScheduleServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("trainer") == null) {

            response.sendRedirect("trainerLogin.jsp");
            return;
        }

        Trainer trainer = (Trainer) session.getAttribute("trainer");

        int trainerId = trainer.getTrainerId();

        TrainerScheduleDAO dao = new TrainerScheduleDAO();

        List<TrainingSession> sessions =
                dao.getSessionsByTrainer(trainerId);

        request.setAttribute("sessions", sessions);

        request.getRequestDispatcher("trainerSchedule.jsp")
               .forward(request, response);
    }
}
