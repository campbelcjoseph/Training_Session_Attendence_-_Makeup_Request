package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Attendance;
import com.model.Student;

public class AttendanceDAO {
	public List<Attendance> getAttendanceByStudent(int studentId) {
		List<Attendance> attendanceList = new ArrayList<Attendance>();
		String sql = "SELECT a.attendance_id, a.session_id, "
		           + "a.student_id, a.attendance_status, "
		           + "a.attendance_date, ts.topic "
		           + "FROM attendance a "
		           + "JOIN training_sessions ts "
		           + "ON a.session_id = ts.session_id "
		           + "WHERE a.student_id = ? "
		           + "ORDER BY a.attendance_date";
		try (Connection con = DBConnection.getConnection()) {
			if (con == null) {
				return attendanceList;
			}

			PreparedStatement ps = con.prepareStatement(sql);
			ps.setInt(1, studentId);
			ResultSet rs = ps.executeQuery();
			 while (rs.next()) {

	                Attendance attendance = new Attendance();

	                attendance.setAttendanceId(
	                    rs.getInt("attendance_id"));

	                attendance.setSessionId(
	                    rs.getInt("session_id"));

	                attendance.setStudentId(
	                    rs.getInt("student_id"));

	                attendance.setAttendanceStatus(
	                    rs.getString("attendance_status"));

	                attendance.setAttendanceDate(
	                    rs.getDate("attendance_date"));

	                attendance.setTopic(
	                    rs.getString("topic"));

	                attendanceList.add(attendance);
	            }

	            rs.close();
	            ps.close();

			 

		}catch (Exception e) {
            e.printStackTrace();
        }
		return attendanceList;
	}
	// Get students belonging to a selected session's batch
    public List<Student> getStudentsBySession(int sessionId) {

        List<Student> studentList = new ArrayList<>();

        String sql = "SELECT s.student_id, s.student_name, "
                   + "s.email, s.batch_id "
                   + "FROM students s "
                   + "JOIN training_sessions ts "
                   + "ON s.batch_id = ts.batch_id "
                   + "WHERE ts.session_id = ? "
                   + "ORDER BY s.student_name";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, sessionId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Student student = new Student();

                student.setStudentId(rs.getInt("student_id"));
                student.setStudentName(rs.getString("student_name"));
                student.setEmail(rs.getString("email"));
                student.setBatchId(rs.getInt("batch_id"));

                studentList.add(student);
            }

            rs.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return studentList;
    }


    // Save or update attendance
    public boolean saveAttendance(int sessionId, int studentId,
                                  String status) {

        String sql = "INSERT INTO attendance "
                   + "(session_id, student_id, attendance_status, attendance_date) "
                   + "VALUES (?, ?, ?, CURDATE()) "
                   + "ON DUPLICATE KEY UPDATE "
                   + "attendance_status = VALUES(attendance_status), "
                   + "attendance_date = CURDATE()";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, sessionId);
            ps.setInt(2, studentId);
            ps.setString(3, status);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

}
