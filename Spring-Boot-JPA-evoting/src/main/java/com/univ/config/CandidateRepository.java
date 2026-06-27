package com.univ.config;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.univ.pojo.Candidate;

public interface CandidateRepository
        extends JpaRepository<Candidate, String> {

    Candidate findByUsername(String username);

    List<Candidate> findByIsApproved(String status);

    List<Candidate> findByIsApprovedAndConstituency(
            String status,
            String constituency
    );

    List<Candidate> findByElectionTypeAndIsApproved(
            String electionType,
            String status
    );

    List<Candidate> findByElectionTypeAndIsApprovedOrderByVoteCountDesc(
            String electionType,
            String status
    );

    List<Candidate> findByIsApprovedOrderByVoteCountDesc(
            String status
    );
}