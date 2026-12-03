package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

import com.model.TrainingSession;

public class TrainingScheduleDAO {

    public List<TrainingSession> getSessionsByBatch(int batchId) {

        List<TrainingSession> sessions =
                new ArrayList<TrainingSession>();

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                return sessions;
            }

            // -----------------------------------------
            // 1. Get today's and upcoming regular sessions
            // -----------------------------------------

            String regularSql =
                    "SELECT ts.session_id, ts.batch_id, "
                  + "ts.topic, ts.session_date, "
                  + "ts.trainer_id, t.trainer_name "
                  + "FROM training_sessions ts "
                  + "JOIN trainers t "
                  + "ON ts.trainer_id = t.trainer_id "
                  + "WHERE ts.batch_id = ? "
                  + "AND ts.session_date >= CURDATE()";

            PreparedStatement ps =
                    con.prepareStatement(regularSql);

            ps.setInt(1, batchId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                TrainingSession session =
                        new TrainingSession();

                session.setSessionId(
                        rs.getInt("session_id"));

                session.setBatchId(
                        rs.getInt("batch_id"));

                session.setTopic(
                        rs.getString("topic"));

                session.setSessionDate(
                        rs.getDate("session_date"));

                session.setTrainerId(
                        rs.getInt("trainer_id"));

                session.setTrainerName(
                        rs.getString("trainer_name"));

                sessions.add(session);
            }

            rs.close();
            ps.close();


            // -----------------------------------------
            // 2. Get today's and upcoming approved
            //    makeup sessions
            // -----------------------------------------

            String makeupSql =
                    "SELECT mr.request_id, "
                  + "ts.session_id, "
                  + "ts.batch_id, "
                  + "ts.topic, "
                  + "mr.preferred_date, "
                  + "ts.trainer_id, "
                  + "t.trainer_name "
                  + "FROM makeup_requests mr "
                  + "JOIN training_sessions ts "
                  + "ON mr.session_id = ts.session_id "
                  + "JOIN trainers t "
                  + "ON ts.trainer_id = t.trainer_id "
                  + "JOIN students s "
                  + "ON mr.student_id = s.student_id "
                  + "WHERE s.batch_id = ? "
                  + "AND mr.status = 'Approved' "
                  + "AND mr.preferred_date >= CURDATE()";

            ps = con.prepareStatement(makeupSql);

            ps.setInt(1, batchId);

            rs = ps.executeQuery();

            while (rs.next()) {

                TrainingSession session =
                        new TrainingSession();

                session.setSessionId(
                        rs.getInt("session_id"));

                session.setBatchId(
                        rs.getInt("batch_id"));

                session.setTopic(
                        rs.getString("topic")
                        + " (Makeup Session)");

                session.setSessionDate(
                        rs.getDate("preferred_date"));

                session.setTrainerId(
                        rs.getInt("trainer_id"));

                session.setTrainerName(
                        rs.getString("trainer_name"));

                sessions.add(session);
            }

            rs.close();
            ps.close();


            // -----------------------------------------
            // 3. Sort everything by date
            // -----------------------------------------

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