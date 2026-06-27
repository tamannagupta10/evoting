package com.univ.dao;

import java.util.List;
import com.univ.pojo.Voter;

public interface VoterDao {
    boolean save(Voter voter) throws Exception;
    List<Voter> getPendingUsers() throws Exception;
	Voter checkUserCredentials(Voter v);
    public boolean Approved(String adhar,String username);
	public boolean rejected(String adhar);
	public Voter getVoterbyAdhar(String adhar);
	public void updateVoter(Voter voter);

}