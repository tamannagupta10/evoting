package com.univ.pojo;

import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table
public class Voter {
	private String username;
	@Id
	private String aadhaar;
	private String email;
	private long phoneno;
	private String dob; 
	private String address;
	private String state;
	private String constituency;
	private String role;
	private String dp;
	private String password;
	private boolean hasVoted = false;
	private String votedCandidateName;
	private String votedElectionIds;
	private String isApproved = "PENDING";
			
	public Voter() 
	{
		super();
	}
	public Voter(String username, String aadhaar, String email, long phoneno, String dob, String address, String state,
			String constituency, String role, String dp, String password, boolean hasVoted, String isApproved) {
		super();
		this.username = username;
		this.aadhaar = aadhaar;
		this.email = email;
		this.phoneno = phoneno;
		this.dob = dob;
		this.address = address;
		this.state = state;
		this.constituency = constituency;
		this.role = role;
		this.dp = dp;
		this.password = password;
		this.hasVoted = hasVoted;
		this.isApproved = isApproved;
	}
	public String getUsername() {
		return username;
	}
	public void setUsername(String username) {
		this.username = username;
	}
	public String getAadhaar() {
		return aadhaar;
	}
	public void setAadhaar(String aadhaar) {
		this.aadhaar = aadhaar;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public long getPhoneno() {
		return phoneno;
	}
	public void setPhoneno(long phoneno) {
		this.phoneno = phoneno;
	}
	public String getDob() {
		return dob;
	}
	public void setDob(String dob) {
		this.dob = dob;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getState() {
		return state;
	}
	public void setState(String state) {
		this.state = state;
	}
	public String getConstituency() {
		return constituency;
	}
	public void setConstituency(String constituency) {
		this.constituency = constituency;
	}
	public String getRole() {
		return role;
	}
	public void setRole(String role) {
		this.role = role;
	}
	public String getDp() {
		return dp;
	}
	public void setDp(String dp) {
		this.dp = dp;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public boolean isHasVoted() {
		return hasVoted;
	}
	public void setHasVoted(boolean hasVoted) {
		this.hasVoted = hasVoted;
	}
	public String getIsApproved() {
		return isApproved;
	}
	public void setIsApproved(String isApproved) {
		this.isApproved = isApproved;
	}
	public String getVotedCandidateName() {
	    return votedCandidateName;
	}

	public void setVotedCandidateName(String votedCandidateName) {
	    this.votedCandidateName = votedCandidateName;
	}
	public String getVotedElectionIds() {
	    return votedElectionIds;
	}

	public void setVotedElectionIds(String votedElectionIds) {
	    this.votedElectionIds = votedElectionIds;
	}
	@Override
	public String toString() {
		return "Voter [username=" + username + ", aadhaar=" + aadhaar + ", email=" + email + ", phoneno=" + phoneno
				+ ", dob=" + dob + ", address=" + address + ", state=" + state + ", constituency=" + constituency
				+ ", role=" + role + ", dp=" + dp + ", password=" + password + ", hasVoted=" + hasVoted
				+  ", votedCandidateName=" + votedCandidateName +", isApproved=" + isApproved + "]";
	} 

	
}