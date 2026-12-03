package com.model;

import java.sql.Date;

public class TrainingSession {
	private int sessionId;
    private int batchId;
    private String topic;
    private Date sessionDate;
    private int trainerId;
    private String trainerName;
    private String batchName;
	public TrainingSession() {
		
	}
	public TrainingSession(int sessionId, int batchId, String topic, Date sessionDate, int trainerId) {
		super();
		this.sessionId = sessionId;
		this.batchId = batchId;
		this.topic = topic;
		this.sessionDate = sessionDate;
		this.trainerId = trainerId;
	}
	public int getSessionId() {
		return sessionId;
	}
	public void setSessionId(int sessionId) {
		this.sessionId = sessionId;
	}
	public int getBatchId() {
		return batchId;
	}
	public void setBatchId(int batchId) {
		this.batchId = batchId;
	}
	public String getTopic() {
		return topic;
	}
	public void setTopic(String topic) {
		this.topic = topic;
	}
	public Date getSessionDate() {
		return sessionDate;
	}
	public void setSessionDate(Date sessionDate) {
		this.sessionDate = sessionDate;
	}
	public int getTrainerId() {
		return trainerId;
	}
	public void setTrainerId(int trainerId) {
		this.trainerId = trainerId;
	}
	public String getTrainerName() {
	    return trainerName;
	}

	public void setTrainerName(String trainerName) {
	    this.trainerName = trainerName;
	}
	public String getBatchName() {
        return batchName;
    }

    public void setBatchName(String batchName) {
        this.batchName = batchName;
    }


}
