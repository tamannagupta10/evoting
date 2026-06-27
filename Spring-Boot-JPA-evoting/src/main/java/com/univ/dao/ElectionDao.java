package com.univ.dao;

import java.util.List;
import com.univ.pojo.Election;

public interface ElectionDao {

    void save(Election e);

    List<Election> getAllElections();

    void startElection(int id);

    void endElection(int id);

    void deleteElection(int id);
    
    List<Election> getStartedElections();
    
    List<Election> getActiveElectionsByConstituency(String constituency);
}