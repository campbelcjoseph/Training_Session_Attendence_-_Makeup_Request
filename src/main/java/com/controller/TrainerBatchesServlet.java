
package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.TrainerBatchesDAO;
import com.model.Batch;
import com.model.Trainer;

@WebServlet("/TrainerBatchesServlet")
public class TrainerBatchesServlet extends HttpServlet {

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

        // Get logged-in trainer
        Trainer trainer =
                (Trainer) session.getAttribute("trainer");

        int trainerId = trainer.getTrainerId();

        // Fetch trainer's batches
        TrainerBatchesDAO dao = new TrainerBatchesDAO();

        List<Batch> batches =
                dao.getBatchesByTrainer(trainerId);

        // Send batches to JSP
        request.setAttribute("batches", batches);

        // Open batch list page
        request.getRequestDispatcher("trainerBatches.jsp")
               .forward(request, response);
    }
}
