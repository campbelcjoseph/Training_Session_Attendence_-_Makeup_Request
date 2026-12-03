package com.model;

public class Batch {

	private int batchId;
    private String batchName;
    private String courseName;
    
    
	public Batch() {
		
	}


	public Batch(int batchId, String batchName, String courseName) {
		super();
		this.batchId = batchId;
		this.batchName = batchName;
		this.courseName = courseName;
	}


	public int getBatchId() {
		return batchId;
	}


	public void setBatchId(int batchId) {
		this.batchId = batchId;
	}


	public String getBatchName() {
		return batchName;
	}


	public void setBatchName(String batchName) {
		this.batchName = batchName;
	}


	public String getCourseName() {
		return courseName;
	}


	public void setCourseName(String courseName) {
		this.courseName = courseName;
	}
    
    
	
}
