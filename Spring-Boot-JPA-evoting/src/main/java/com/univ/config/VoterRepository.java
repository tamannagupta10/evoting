package com.univ.config;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;

import com.univ.pojo.Voter;

public interface VoterRepository extends JpaRepository<Voter, String> {

    List<Voter> findByIsApproved(String status);

    Voter findByUsername(String username);

    @Modifying
    @Query("update Voter v set v.isApproved = :status where v.aadhaar = :adhar")
    int updateStatus(String status, String adhar);
}