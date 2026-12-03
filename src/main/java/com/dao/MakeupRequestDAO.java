package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.MakeupRequest;
import com.model.TrainingSession;

public class MakeupRequestDAO {

	// Get absent sessions of a student

	public List<TrainingSession> getAbsentSessions(int studentId) {
		List<TrainingSession> absentSessions = new ArrayList<TrainingSession>();
		String sql = "SELECT ts.session_id, ts.batch_id, "
		           + "ts.topic, ts.session_date "
		           + "FROM attendance a "
		           + "JOIN training_sessions ts "
		           + "ON a.session_id = ts.session_id "
		           + "WHERE a.student_id = ? "
		           + "AND a.attendance_status = 'Absent' "
		           + "AND ts.session_date <= CURDATE() "
		           + "AND NOT EXISTS ( "
		           + "    SELECT 1 FROM makeup_requests mr "
		           + "    WHERE mr.student_id = a.student_id "
		           + "    AND mr.session_id = a.session_id "
		           + ") "
		           + "ORDER BY ts.session_date";

		try (Connection con = DBConnection.getConnection()) {

			PreparedStatement ps = con.prepareStatement(sql);

			ps.setInt(1, studentId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				TrainingSession training = new TrainingSession();

				training.setSessionId(rs.getInt("session_id"));
				training.setBatchId(rs.getInt("batch_id"));
				training.setTopic(rs.getString("topic"));
				training.setSessionDate(rs.getDate("session_date"));

				absentSessions.add(training);
			}

			rs.close();
			ps.close();

		} catch (Exception e) {

			e.printStackTrace();
		}

		return absentSessions;
	}
	
	 // Save makeup request
    public boolean saveMakeupRequest(MakeupRequest request) {

        String sql = "INSERT INTO makeup_requests "
                   + "(student_id, session_id, reason, preferred_date, status) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, request.getStudentId());
            ps.setInt(2, request.getSessionId());
            ps.setString(3, request.getReason());
            ps.setDate(4, request.getPreferredDate());
            ps.setString(5, "Pending");

            int rows = ps.executeUpdate();

            return rows > 0;

        } catch (Exception e) {

            e.printStackTrace();

        }

        return false;
    }
    
    public boolean isRequestExists(int studentId, int sessionId) {

        String sql = "SELECT COUNT(*) FROM makeup_requests "
                   + "WHERE student_id = ? AND session_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);
            ps.setInt(2, sessionId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1) > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    // 4. Get student's makeup request history
    // ----------------------------------------------------
    public List<MakeupRequest> getStudentRequests(int studentId) {

        List<MakeupRequest> requests = new ArrayList<>();

        String sql = "SELECT mr.request_id, "
                   + "mr.student_id, "
                   + "mr.session_id, "
                   + "mr.reason, "
                   + "mr.preferred_date, "
                   + "mr.status, "
                   + "mr.trainer_note "
                   + "FROM makeup_requests mr "
                   + "WHERE mr.student_id = ? "
                   + "ORDER BY mr.request_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                MakeupRequest request = new MakeupRequest();

                request.setRequestId(rs.getInt("request_id"));
                request.setStudentId(rs.getInt("student_id"));
                request.setSessionId(rs.getInt("session_id"));
                request.setReason(rs.getString("reason"));
                request.setPreferredDate(rs.getDate("preferred_date"));
                request.setStatus(rs.getString("status"));
                request.setTrainerNote(rs.getString("trainer_note"));

                requests.add(request);
            }

            rs.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return requests;
    }
 // 5. Get all makeup requests for trainer
    public List<MakeupRequest> getAllMakeupRequests() {

        List<MakeupRequest> requests =
                new ArrayList<MakeupRequest>();

        String sql = "SELECT mr.request_id, "
                + "mr.student_id, "
                + "mr.session_id, "
                + "mr.reason, "
                + "mr.preferred_date, "
                + "mr.status, "
                + "mr.trainer_note, "
                + "s.student_name, "
                + "b.batch_name, "
                + "ts.topic, "
                + "ts.session_date "
                + "FROM makeup_requests mr "
                + "JOIN students s "
                + "ON mr.student_id = s.student_id "
                + "JOIN training_sessions ts "
                + "ON mr.session_id = ts.session_id "
                + "JOIN batches b "
                + "ON ts.batch_id = b.batch_id "
                + "WHERE mr.status = 'Pending' "
                + "ORDER BY mr.request_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                MakeupRequest request =
                        new MakeupRequest();

                request.setRequestId(
                        rs.getInt("request_id"));

                request.setStudentId(
                        rs.getInt("student_id"));

                request.setSessionId(
                        rs.getInt("session_id"));

                request.setReason(
                        rs.getString("reason"));

                request.setPreferredDate(
                        rs.getDate("preferred_date"));

                request.setStatus(
                        rs.getString("status"));

                request.setTrainerNote(
                        rs.getString("trainer_note"));

                // Extra trainer-view information
                request.setStudentName(
                        rs.getString("student_name"));

                request.setBatchName(
                        rs.getString("batch_name"));

                request.setTopic(
                        rs.getString("topic"));

                request.setSessionDate(
                        rs.getDate("session_date"));

                requests.add(request);
            }

            rs.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return requests;
    }


    // 6. Update makeup request status and trainer note
    public boolean updateMakeupRequestStatus(
            int requestId,
            String status,
            String trainerNote) {

        String sql = "UPDATE makeup_requests "
                   + "SET status = ?, trainer_note = ? "
                   + "WHERE request_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setString(2, trainerNote);
            ps.setInt(3, requestId);

            int rows = ps.executeUpdate();

            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}


