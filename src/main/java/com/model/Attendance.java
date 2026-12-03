package com.model;

import java.sql.Date;

public class Attendance {

    private int attendanceId;
    private int sessionId;
    private int studentId;
    private String attendanceStatus;
    private Date attendanceDate;
    private String topic;

    public Attendance() {
    }

    public Attendance(int attendanceId, int sessionId, int studentId,
                      String attendanceStatus, Date attendanceDate,
                      String topic) {

        this.attendanceId = attendanceId;
        this.sessionId = sessionId;
        this.studentId = studentId;
        this.attendanceStatus = attendanceStatus;
        this.attendanceDate = attendanceDate;
        this.topic = topic;
    }

    public int getAttendanceId() {
        return attendanceId;
    }

    public void setAttendanceId(int attendanceId) {
        this.attendanceId = attendanceId;
    }

    public int getSessionId() {
        return sessionId;
    }

    public void setSessionId(int sessionId) {
        this.sessionId = sessionId;
    }

    public int getStudentId() {
        return studentId;
    }

    public void setStudentId(int studentId) {
        this.studentId = studentId;
    }

    public String getAttendanceStatus() {
        return attendanceStatus;
    }

    public void setAttendanceStatus(String attendanceStatus) {
        this.attendanceStatus = attendanceStatus;
    }

    public Date getAttendanceDate() {
        return attendanceDate;
    }

    public void setAttendanceDate(Date attendanceDate) {
        this.attendanceDate = attendanceDate;
    }

    public String getTopic() {
        return topic;
    }

    public void setTopic(String topic) {
        this.topic = topic;
    }
}