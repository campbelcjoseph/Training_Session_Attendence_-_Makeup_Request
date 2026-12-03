
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

import com.model.TrainingSession;

public class TrainerScheduleDAO {

    public List<TrainingSession> getSessionsByTrainer(int trainerId) {

        List<TrainingSession> sessions =
                new ArrayList<TrainingSession>();

        try (Connection con = DBConnection.getConnection()) {

            // 1. Get regular upcoming sessions
            String regularSql =
                    "SELECT ts.session_id, ts.batch_id, "
                  + "b.batch_name, ts.topic, ts.session_date "
                  + "FROM training_sessions ts "
                  + "JOIN batches b ON ts.batch_id = b.batch_id "
                  + "WHERE ts.trainer_id = ? "
                  + "AND ts.session_date >= CURDATE()";

            PreparedStatement ps =
                    con.prepareStatement(regularSql);

            ps.setInt(1, trainerId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                TrainingSession training =
                        new TrainingSession();

                training.setSessionId(rs.getInt("session_id"));
                training.setBatchId(rs.getInt("batch_id"));
                training.setBatchName(rs.getString("batch_name"));
                training.setTopic(rs.getString("topic"));
                training.setSessionDate(rs.getDate("session_date"));

                sessions.add(training);
            }

            rs.close();
            ps.close();

            // 2. Get approved makeup sessions assigned to this trainer
            String makeupSql =
                    "SELECT ts.session_id, ts.batch_id, "
                  + "b.batch_name, ts.topic, "
                  + "mr.preferred_date "
                  + "FROM makeup_requests mr "
                  + "JOIN training_sessions ts "
                  + "ON mr.session_id = ts.session_id "
                  + "JOIN batches b "
                  + "ON ts.batch_id = b.batch_id "
                  + "WHERE ts.trainer_id = ? "
                  + "AND mr.status = 'Approved' "
                  + "AND mr.preferred_date >= CURDATE()";

            ps = con.prepareStatement(makeupSql);

            ps.setInt(1, trainerId);

            rs = ps.executeQuery();

            while (rs.next()) {

                TrainingSession training =
                        new TrainingSession();

                training.setSessionId(rs.getInt("session_id"));
                training.setBatchId(rs.getInt("batch_id"));
                training.setBatchName(rs.getString("batch_name"));

                training.setTopic(
                        rs.getString("topic") + " (Makeup Session)");

                training.setSessionDate(
                        rs.getDate("preferred_date"));

                sessions.add(training);
            }

            rs.close();
            ps.close();

            // 3. Sort regular and makeup sessions by date
            sessions.sort(
                Comparator.comparing(
                    TrainingSession::getSessionDate
                )
            );

        } catch (Exception e) {
            e.printStackTrace();
        }

        return sessions;
    }
}
