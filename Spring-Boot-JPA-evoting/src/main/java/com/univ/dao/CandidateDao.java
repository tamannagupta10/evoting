package com.univ.dao;

import java.util.List;

import com.univ.pojo.Candidate;

public interface CandidateDao {
	 boolean save(Candidate candi) throws Exception;
	    List<Candidate> getPendingUsers() throws Exception;
	    List<Candidate> getAllCandidate();
		Candidate checkUserCredentials(Candidate candi);
	    public boolean Approved(String adhar,String username);
		public boolean rejected(String adhar);
		public Candidate getCandidatebyAdhar(String adhar);
		List<Candidate> getApprovedCandidatesByConstituency(String constituency);
	    public List<Candidate> getCandidatebyElectionId(int electionId);
	    boolean addVote(String aadhaar);
	    public Candidate getCandidateById(String aadhaar);
	    public List<Candidate> getApprovedCandidates();
	    List<Candidate> getResultByElectionId(int electionId);
	    List<Candidate> getResultCandidates();

}
