package com.model;

import java.sql.Date;

public class MakeupRequest {

    private int requestId;
    private int studentId;
    private int sessionId;
    private String reason;
    private Date preferredDate;
    private String status;
    private String trainerNote;

    // Extra fields for trainer view
    private String studentName;
    private String batchName;
    private String topic;
    private Date sessionDate;

    public MakeupRequest() {

    }

    public MakeupRequest(int requestId, int studentId, int sessionId,
            String reason, Date preferredDate, String status,
            String trainerNote) {

        super();

        this.requestId = requestId;
        this.studentId = studentId;
        this.sessionId = sessionId;
        this.reason = reason;
        this.preferredDate = preferredDate;
        this.status = status;
        this.trainerNote = trainerNote;
    }

    public int getRequestId() {
        return requestId;
    }

    public void setRequestId(int requestId) {
        this.requestId = requestId;
    }

    public int getStudentId() {
        return studentId;
    }

    public void setStudentId(int studentId) {
        this.studentId = studentId;
    }

    public int getSessionId() {
        return sessionId;
    }

    public void setSessionId(int sessionId) {
        this.sessionId = sessionId;
    }

    public String getReason() {
        return reason;
    }

    public void setReason(String reason) {
        this.reason = reason;
    }

    public Date getPreferredDate() {
        return preferredDate;
    }

    public void setPreferredDate(Date preferredDate) {
        this.preferredDate = preferredDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getTrainerNote() {
        return trainerNote;
    }

    public void setTrainerNote(String trainerNote) {
        this.trainerNote = trainerNote;
    }

    // Student name
    public String getStudentName() {
        return studentName;
    }

    public void setStudentName(String studentName) {
        this.studentName = studentName;
    }

    // Batch name
    public String getBatchName() {
        return batchName;
    }

    public void setBatchName(String batchName) {
        this.batchName = batchName;
    }

    // Session topic
    public String getTopic() {
        return topic;
    }

    public void setTopic(String topic) {
        this.topic = topic;
    }

    // Session date
    public Date getSessionDate() {
        return sessionDate;
    }

    public void setSessionDate(Date sessionDate) {
        this.sessionDate = sessionDate;
    }
}