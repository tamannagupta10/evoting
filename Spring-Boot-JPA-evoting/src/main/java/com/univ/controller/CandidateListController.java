package com.univ.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.univ.dao.CandidateDao;
import com.univ.pojo.Candidate;

@Controller
public class CandidateListController {

    @Autowired
    private CandidateDao candidateDao;

    @PostMapping("/CandidateList")
    public ModelAndView candidateList(
            @RequestParam int electionId) {

        List<Candidate> candidates =
                candidateDao.getCandidatebyElectionId(
                        electionId
                );

        ModelAndView mv =
                new ModelAndView();

        // JSP/Page ko data bhejna
        mv.addObject(
                "candidates",
                candidates
        );

        // page name
        mv.setViewName("CandidatesList");

        return mv;
    }
}