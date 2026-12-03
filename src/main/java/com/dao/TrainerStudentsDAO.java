
package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Student;

public class TrainerStudentsDAO {

    public List<Student> getStudentsByBatch(int batchId) {

        List<Student> students = new ArrayList<Student>();

        String sql =
                "SELECT student_id, student_name, email, batch_id "
              + "FROM students "
              + "WHERE batch_id = ? "
              + "ORDER BY student_name ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, batchId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Student student = new Student();

                student.setStudentId(rs.getInt("student_id"));
                student.setStudentName(rs.getString("student_name"));
                student.setEmail(rs.getString("email"));
                student.setBatchId(rs.getInt("batch_id"));

                students.add(student);
            }

            rs.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return students;
    }
}
