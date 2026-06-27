package com.univ.daoimpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.univ.config.ElectionRepository;
import com.univ.dao.ElectionDao;
import com.univ.pojo.Election;

@Component
@Transactional
public class ElectionDaoImpl implements ElectionDao {

    @Autowired
    private ElectionRepository electionRepository;

    @Override
    public void save(Election e) {
        e.setStatus("UPCOMING");
        electionRepository.save(e);
    }

    @Override
    public List<Election> getAllElections() {
        return electionRepository.findAll();
    }

    @Override
    public void startElection(int id) {

        Election e =
                electionRepository.findById(id).orElse(null);

        if (e != null) {
            e.setStatus("ACTIVE");
            electionRepository.save(e);
        }
    }

    @Override
    public void endElection(int id) {

        Election e =
                electionRepository.findById(id).orElse(null);

        if (e != null) {
            e.setStatus("COMPLETED");
            electionRepository.save(e);
        }
    }

    @Override
    public void deleteElection(int id) {
        electionRepository.deleteById(id);
    }

    @Override
    public List<Election> getStartedElections() {
        return electionRepository.findByStatus("ACTIVE");
    }

    @Override
    public List<Election> getActiveElectionsByConstituency(
            String constituency) {

        return electionRepository
                .findByStatusAndConstituency(
                        "ACTIVE",
                        constituency
                );
    }
}