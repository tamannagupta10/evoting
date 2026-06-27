package com.univ.config;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.univ.pojo.Election;

public interface ElectionRepository
        extends JpaRepository<Election, Integer> {

    List<Election> findByStatus(String status);

    List<Election> findByStatusAndConstituency(
            String status,
            String constituency
    );
}