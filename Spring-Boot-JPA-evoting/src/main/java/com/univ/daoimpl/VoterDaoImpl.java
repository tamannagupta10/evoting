package com.univ.daoimpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.univ.config.VoterRepository;
import com.univ.dao.VoterDao;
import com.univ.pojo.Voter;

@Component
@Transactional
public class VoterDaoImpl implements VoterDao {

    @Autowired
    private VoterRepository voterRepository;

    @Override
    public boolean save(Voter v) {
        try {
            if (v != null) {
                voterRepository.save(v);
                return true;
            }
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Voter> getPendingUsers() {
        try {
            return voterRepository.findByIsApproved("PENDING");
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public Voter checkUserCredentials(Voter v) {
        try {

            Voter voter =
                    voterRepository.findByUsername(v.getUsername());

            if (voter != null &&
                voter.getPassword() != null &&
                voter.getPassword().equals(v.getPassword())) {

                return voter;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public boolean Approved(String adhar, String username) {

        try {

            String pass = username + "@1234";

            Voter voter =
                    voterRepository.findById(adhar).orElse(null);

            if (voter != null) {

                voter.setIsApproved("Approved");
                voter.setPassword(pass);

                voterRepository.save(voter);

                return true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean rejected(String adhar) {

        try {

            Voter voter =
                    voterRepository.findById(adhar).orElse(null);

            if (voter != null) {

                voter.setIsApproved("Rejected");

                voterRepository.save(voter);

                return true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public Voter getVoterbyAdhar(String adhar) {

        try {
            return voterRepository.findById(adhar).orElse(null);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override
    public void updateVoter(Voter voter) {

        try {
            voterRepository.save(voter);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}