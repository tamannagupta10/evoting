package com.univ.daoimpl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import com.univ.config.CandidateRepository;
import com.univ.config.ElectionRepository;
import com.univ.dao.CandidateDao;
import com.univ.pojo.Candidate;
import com.univ.pojo.Election;

@Component
@Transactional
public class CandidateDaoImpl implements CandidateDao {

    @Autowired
    private CandidateRepository candidateRepository;

    @Autowired
    private ElectionRepository electionRepository;

    @Override
    public boolean save(Candidate candi) {
        try {
            if (candi != null) {
                candidateRepository.save(candi);
                return true;
            }
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Candidate> getPendingUsers() {
        return candidateRepository.findByIsApproved("PENDING");
    }

    @Override
    public Candidate checkUserCredentials(Candidate candi) {

        try {

            Candidate candidate =
                    candidateRepository.findByUsername(
                            candi.getUsername());

            if (candidate != null
                    && "Approved".equals(candidate.getIsApproved())
                    && candidate.getPassword() != null
                    && candidate.getPassword()
                            .equals(candi.getPassword())) {

                return candidate;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public boolean Approved(String adhar, String username) {

        try {

            Candidate candidate =
                    candidateRepository.findById(adhar)
                            .orElse(null);

            if (candidate != null) {

                candidate.setIsApproved("Approved");
                candidate.setPassword(username + "@1234");

                candidateRepository.save(candidate);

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

            Candidate candidate =
                    candidateRepository.findById(adhar)
                            .orElse(null);

            if (candidate != null) {

                candidate.setIsApproved("Rejected");

                candidateRepository.save(candidate);

                return true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public List<Candidate> getAllCandidate() {
        return candidateRepository.findAll();
    }

    @Override
    public Candidate getCandidatebyAdhar(String adhar) {
        return candidateRepository.findById(adhar).orElse(null);
    }

    @Override
    public List<Candidate> getApprovedCandidatesByConstituency(
            String constituency) {

        return candidateRepository
                .findByIsApprovedAndConstituency(
                        "Approved",
                        constituency);
    }

    @Override
    public List<Candidate> getCandidatebyElectionId(
            int electionId) {

        Election election =
                electionRepository.findById(electionId)
                        .orElse(null);

        if (election == null) {
            return null;
        }

        return candidateRepository
                .findByElectionTypeAndIsApproved(
                        election.getTitle(),
                        "Approved");
    }

    @Override
    public boolean addVote(String aadhaar) {

        try {

            Candidate c =
                    candidateRepository.findById(aadhaar)
                            .orElse(null);

            if (c != null) {

                c.setVoteCount(
                        c.getVoteCount() + 1);

                candidateRepository.save(c);

                return true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public Candidate getCandidateById(String aadhaar) {
        return candidateRepository.findById(aadhaar)
                .orElse(null);
    }

    @Override
    public List<Candidate> getApprovedCandidates() {

        return candidateRepository
                .findByIsApproved("Approved");
    }

    @Override
    public List<Candidate> getResultByElectionId(
            int electionId) {

        Election election =
                electionRepository.findById(electionId)
                        .orElse(null);

        if (election == null) {
            return null;
        }

        return candidateRepository
                .findByElectionTypeAndIsApprovedOrderByVoteCountDesc(
                        election.getTitle(),
                        "Approved");
    }

    @Override
    public List<Candidate> getResultCandidates() {

        return candidateRepository
                .findByIsApprovedOrderByVoteCountDesc(
                        "Approved");
    }
}