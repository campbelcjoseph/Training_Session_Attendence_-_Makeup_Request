package com.model;

public class Trainer {
	 private int trainerId;
	    private String trainerName;
	    private String email;
	    private String password;
		public Trainer() {
			
		}
		public Trainer(int trainerId, String trainerName, String email, String password) {
			super();
			this.trainerId = trainerId;
			this.trainerName = trainerName;
			this.email = email;
			this.password = password;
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
		public String getEmail() {
			return email;
		}
		public void setEmail(String email) {
			this.email = email;
		}
		public String getPassword() {
			return password;
		}
		public void setPassword(String password) {
			this.password = password;
		}
	    
	    
}
