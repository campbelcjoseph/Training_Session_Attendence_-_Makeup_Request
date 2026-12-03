
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Batch;

public class TrainerBatchesDAO {

    public List<Batch> getBatchesByTrainer(int trainerId) {

        List<Batch> batches = new ArrayList<Batch>();

        String sql =
                "SELECT DISTINCT ts.batch_id, "
              + "b.batch_name, b.course_name "
              + "FROM training_sessions ts "
              + "JOIN batches b ON ts.batch_id = b.batch_id "
              + "WHERE ts.trainer_id = ? "
              + "ORDER BY b.batch_name";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, trainerId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Batch batch = new Batch();

                batch.setBatchId(rs.getInt("batch_id"));
                batch.setBatchName(rs.getString("batch_name"));
                batch.setCourseName(rs.getString("course_name"));

                batches.add(batch);
            }

            rs.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return batches;
    }
}
