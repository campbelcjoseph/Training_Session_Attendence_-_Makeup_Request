
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.Trainer;

public class TrainerLoginDAO {

    public Trainer validateTrainer(String email, String password) {

        Trainer trainer = null;

        String sql = "SELECT * FROM trainers WHERE email = ? AND password = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                trainer = new Trainer();

                trainer.setTrainerId(rs.getInt("trainer_id"));
                trainer.setTrainerName(rs.getString("trainer_name"));
                trainer.setEmail(rs.getString("email"));
                trainer.setPassword(rs.getString("password"));
            }

            rs.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return trainer;
    }
}
