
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
import com.dao.TrainerStudentsDAO;
import com.model.Batch;
import com.model.Student;
import com.model.Trainer;

@WebServlet("/TrainerStudentsServlet")
public class TrainerStudentsServlet extends HttpServlet {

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

        // Get selected batch ID
        String batchIdParam = request.getParameter("batchId");

        if (batchIdParam == null || batchIdParam.trim().isEmpty()) {
            response.sendRedirect("TrainerBatchesServlet");
            return;
        }

        int batchId;

        try {
            batchId = Integer.parseInt(batchIdParam);
        } catch (NumberFormatException e) {
            response.sendRedirect("TrainerBatchesServlet");
            return;
        }

        // Check whether this batch belongs to the trainer
        TrainerBatchesDAO batchDAO = new TrainerBatchesDAO();

        List<Batch> batches =
                batchDAO.getBatchesByTrainer(trainerId);

        Batch selectedBatch = null;

        for (Batch batch : batches) {

            if (batch.getBatchId() == batchId) {
                selectedBatch = batch;
                break;
            }
        }

        // Prevent access to another trainer's batch
        if (selectedBatch == null) {
            response.sendRedirect("TrainerBatchesServlet");
            return;
        }

        // Retrieve students from the selected batch
        TrainerStudentsDAO dao = new TrainerStudentsDAO();

        List<Student> students =
                dao.getStudentsByBatch(batchId);

        request.setAttribute("students", students);
        request.setAttribute("selectedBatch", selectedBatch);

        // Open student details page
        request.getRequestDispatcher("trainerStudents.jsp")
               .forward(request, response);
    }
}
