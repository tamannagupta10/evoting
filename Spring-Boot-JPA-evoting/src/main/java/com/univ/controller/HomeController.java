
package com.univ.controller;

import java.io.File;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.io.ClassPathResource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;

import com.univ.dao.CandidateDao;
import com.univ.dao.ElectionDao;
import com.univ.dao.VoterDao;
import com.univ.pojo.Candidate;
import com.univ.pojo.Election;
import com.univ.pojo.Voter;
import com.univ.controller.MailSender;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class HomeController {

    @Autowired
    private VoterDao voterDao;

    @Autowired
    private ElectionDao electionDao;

    @Autowired
    private CandidateDao candidateDao;

    @Autowired
    private MailSender mailSender;

    // ================= ELECTION =================

    @GetMapping("/elections")
    public String electionsPage(Model m) {

        m.addAttribute(
                "elections",
                electionDao.getAllElections()
        );

        return "elections";
    }

    @PostMapping("/addElection")
    public String addElection(Election e) {

        electionDao.save(e);

        return "redirect:/elections";
    }

    @PostMapping("/startElection")
    public String startElection(@RequestParam int id) {

        electionDao.startElection(id);

        return "redirect:/elections";
    }

    @PostMapping("/endElection")
    public String endElection(@RequestParam int id) {

        electionDao.endElection(id);

        return "redirect:/elections";
    }

    @PostMapping("/deleteElection")
    public String deleteElection(@RequestParam int id) {

        electionDao.deleteElection(id);

        return "redirect:/elections";
    }

    // ================= HOME =================

    @GetMapping("/")
    public String home(Model m) {

        List<Election> startedElections =
                electionDao.getStartedElections();

        m.addAttribute("elections", startedElections);

        List<Candidate> resultCandidates =
                candidateDao.getResultCandidates();

        m.addAttribute(
                "resultCandidates",
                resultCandidates
        );
        List<Candidate> approvedCandidates =
                candidateDao.getApprovedCandidates();

        m.addAttribute(
                "approvedCandidates",
                approvedCandidates
        );

        return "index";
    }

    // ================= REGISTER =================

    @PostMapping("/doRegister")
    public ModelAndView doRegister(

            @RequestParam String username,
            @RequestParam String aadhaar,
            @RequestParam String email,
            @RequestParam String constituency,
            @RequestParam String phoneno,
            @RequestParam String address,
            @RequestParam String state,
            @RequestParam String dob,
            @RequestParam MultipartFile dp,
            @RequestParam String role,

            @RequestParam(required = false)
            String partyName,

            @RequestParam(required = false)
            String electionType,

            @RequestParam(required = false)
            String manifesto,

            @RequestParam(required = false)
            MultipartFile partySymbol

    ) throws Exception {

        long phone = Long.parseLong(phoneno);

        ModelAndView mv;

        String uploadDir =
                System.getProperty("user.dir")
                + File.separator
                + "src"
                + File.separator
                + "main"
                + File.separator
                + "webapp"
                + File.separator
                + "dp";

        File dir = new File(uploadDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }

        // ===== SAVE DP =====

        String dpName = dp.getOriginalFilename();

        File saveDp =
                new File(uploadDir + File.separator + dpName);

        dp.transferTo(saveDp);

        // ================= VOTER =================

        if(role.equalsIgnoreCase("VOTER")) {

            Voter v = new Voter();

            v.setHasVoted(false);

            v.setIsApproved("PENDING");

            v.setUsername(username);

            v.setAadhaar(aadhaar);

            v.setEmail(email);

            v.setConstituency(constituency);

            v.setPhoneno(phone);

            v.setAddress(address);

            v.setState(state);

            v.setDob(dob);

            v.setDp(dpName);

            v.setRole(role);

            if(voterDao.save(v)) {

                mv = new ModelAndView(
                        "index",
                        "msg",
                        "Voter Request Sent Successfully"
                );

                mv.addObject("type", "success");

            } else {

                mv = new ModelAndView(
                        "reg",
                        "msg",
                        "Request Failed"
                );

                mv.addObject("type", "error");
            }

            return mv;
        }

        // ================= CANDIDATE =================

        else if(role.equalsIgnoreCase("CANDIDATE")) {

            Candidate c = new Candidate();

            c.setUsername(username);

            c.setAadhaar(aadhaar);

            c.setEmail(email);

            c.setConstituency(constituency);

            c.setPhoneno(phone);

            c.setAddress(address);

            c.setState(state);

            c.setDob(dob);

            c.setDp(dpName);

            c.setRole(role);

            c.setPartyName(partyName);

            c.setElectionType(electionType);


            c.setIsApproved("PENDING");

            // ===== SAVE SYMBOL =====

            if(partySymbol != null &&
               !partySymbol.isEmpty()) {

                String symbolName =
                        partySymbol.getOriginalFilename();

                File symbolSave =
                        new File(uploadDir
                        + File.separator
                        + symbolName);

                partySymbol.transferTo(symbolSave);

                c.setPartySymbol(symbolName);
            }

            if(candidateDao.save(c)) {

                Voter temp = new Voter();

                temp.setEmail(c.getEmail());

                temp.setUsername(c.getUsername());

                String text =

                "<div style='font-family:Arial;padding:20px'>" +

                "<h2 style='color:blue;'>📩 Candidate Registration Request Submitted</h2>" +

                "<p>Dear <b>" + c.getUsername() + "</b>,</p>" +

                "<p>Your request has been sent for approval.</p>" +

                "<p>You will receive login credentials after admin approval.</p>" +

                "</div>";

                mailSender.sendMail(
                        temp,
                        "Candidate Registration",
                        text
                );

                mv = new ModelAndView(
                        "index",
                        "msg",
                        "Candidate Request Sent Successfully"
                );

                mv.addObject("type", "success");

            } else {

                mv = new ModelAndView(
                        "reg",
                        "msg",
                        "Request Failed"
                );

                mv.addObject("type", "error");
            }

            return mv;
        }

        mv = new ModelAndView(
                "reg",
                "msg",
                "Invalid Role"
        );

        mv.addObject("type", "error");

        return mv;
    }

    // ================= STATIC PAGES =================

    @GetMapping("/about")
    public String about() {
        return "about";
    }

    @GetMapping("/reg")
    public String reg() {
        return "reg";
    }

    @GetMapping("/login")
    public String login() {
        return "login";
    }
    @GetMapping("/allCandidates")
    public ModelAndView allCandidates() {

        List<Candidate> candidates = candidateDao.getApprovedCandidates();

        ModelAndView mv = new ModelAndView();

        mv.addObject("candidates", candidates);
        mv.setViewName("CandidatesList");

        return mv;
    }

    // ================= LOGIN =================

    @PostMapping("/checkUser")
    public String loginCredential(

            @RequestParam String role,
            @RequestParam String username,
            @RequestParam String password,
            Model m,
            HttpServletRequest request

    ) {

        HttpSession session =
                request.getSession(false);

        if(session != null) {
            session.invalidate();
        }

        session = request.getSession(true);

        // ===== ADMIN =====

        if(role.equals("ADMIN")
                &&
           username.equals("admin@gmail.com")
                &&
           password.equals("admin@123")) {

            session.setAttribute("user", username);

            return "redirect:/adminhome";
        }

        // ===== VOTER =====

        if(role.equalsIgnoreCase("VOTER")) {

            Voter temp = new Voter();

            temp.setUsername(username);

            temp.setPassword(password);

            Voter voter =
                    voterDao.checkUserCredentials(temp);

            if(voter != null) {

                session.setAttribute(
                        "loggedInVoter",
                        voter
                );

                session.setAttribute(
                        "dp",
                        voter.getDp()
                );

                return "redirect:/voterhome";
            }
        }

        // ===== CANDIDATE =====

        else if(role.equalsIgnoreCase("CANDIDATE")) {

            Candidate c = new Candidate();

            c.setUsername(username);

            c.setPassword(password);

            Candidate candidate =
                    candidateDao.checkUserCredentials(c);

            if(candidate != null) {

                session.setAttribute(
                        "loggedInCandidate",
                        candidate
                );

                session.setAttribute(
                        "dp",
                        candidate.getDp()
                );

                return "candidatehome";
            }
        }

        m.addAttribute("msg", "Invalid credentials");

        return "login";
    }

    // ================= ADMIN HOME =================

    @GetMapping("/adminhome")
    public ModelAndView adminhome() throws Exception {

        List<Voter> voters =
                voterDao.getPendingUsers();

        List<Candidate> candidates =
                candidateDao.getPendingUsers();

        ModelAndView mv =
                new ModelAndView("adminhome");

        mv.addObject("voters", voters);

        mv.addObject(
                "pendingCandidates",
                candidates
        );

        return mv;
    }

    // ================= PENDING VOTERS =================

    @GetMapping("/pendingVoters")
    public String pendingVoters(Model m) throws Exception {

        List<Voter> list =
                voterDao.getPendingUsers();

        m.addAttribute("pvoter", list);

        return "pendingVoters";
    }

    // ================= APPROVE VOTER =================

    @PostMapping("/approveUser")
    public ModelAndView approve(
            @RequestParam String aadhaar) {

        ModelAndView mv;

        Voter v =
                voterDao.getVoterbyAdhar(aadhaar);

        if(voterDao.Approved(
                aadhaar,
                v.getUsername()
        )) {

            String pass =
                    v.getUsername() + "@1234";

            String approvetext =

            "<div style='font-family:Arial; padding:20px; background:#f4f4f4'>" +

            "<div style='max-width:600px; margin:auto; background:white; padding:20px; border-radius:10px;'>" +

            "<h2 style='color:green;'>✅ Voter Request Approved</h2>" +

            "<p>Dear <b>" + v.getUsername() + "</b>,</p>" +

            "<p>Your voter registration request has been <b style='color:green;'>APPROVED</b>.</p>" +

            "<p>You can now login using the credentials below:</p>" +

            "<div style='background:#f9f9f9; padding:15px; border-radius:8px;'>" +

            "<p><b>Username:</b> " + v.getUsername() + "</p>" +

            "<p><b>Password:</b> " + pass + "</p>" +

            "</div>" +

            "<p style='color:red;'><b>⚠ Please change your password after first login.</b></p>" +

            "<br>" +

            "<p><b>Thank You,</b></p>" +

            "<p>Universal Informatics Team</p>" +

            "<hr>" +

            "<small>This is an automated email. Please do not reply.</small>" +

            "</div>" +

            "</div>";

            mailSender.sendMail(
                    v,
                    "Request Approved",
                    approvetext
            );

            mv = new ModelAndView(
                    "pendingVoters",
                    "msg",
                    "Approved Successfully"
            );

            mv.addObject("type", "success");

        } else {

            mv = new ModelAndView(
                    "pendingVoters",
                    "msg",
                    "Something Went Wrong"
            );

            mv.addObject("type", "error");
        }

        return mv;
    }

    // ================= REJECT VOTER =================

    @PostMapping("/rejectUser")
    public ModelAndView reject(
            @RequestParam String aadhaar) {

        ModelAndView mv;

        Voter v =
                voterDao.getVoterbyAdhar(aadhaar);

        if(voterDao.rejected(aadhaar)) {

            String rejecttext =

            "<div style='font-family:Arial; padding:20px; background:#f4f4f4'>" +

            "<div style='max-width:600px; margin:auto; background:white; padding:20px; border-radius:10px;'>" +

            "<h2 style='color:red;'>❌ Voter Request Rejected</h2>" +

            "<p>Dear <b>" + v.getUsername() + "</b>,</p>" +

            "<p>We regret to inform you that your voter registration request has been <b style='color:red;'>REJECTED</b>.</p>" +

            "<p>Please check your details or contact admin for more information.</p>" +

            "<br>" +

            "<p><b>Thank You,</b></p>" +

            "<p>Universal Informatics Team</p>" +

            "<hr>" +

            "<small>This is an automated email. Please do not reply.</small>" +

            "</div>" +

            "</div>";

            mailSender.sendMail(
                    v,
                    "Request Rejected",
                    rejecttext
            );

            mv = new ModelAndView(
                    "pendingVoters",
                    "msg",
                    "Rejected Successfully"
            );

            mv.addObject("type", "success");

        } else {

            mv = new ModelAndView(
                    "pendingVoters",
                    "msg",
                    "Something Went Wrong"
            );

            mv.addObject("type", "error");
        }

        return mv;
    }

    // ================= PENDING CANDIDATES =================

    @GetMapping("/pendingCandidate")
    public String pendingCandidates(Model m) throws Exception {

        List<Candidate> list =
                candidateDao.getPendingUsers();

        m.addAttribute("pCandidate", list);

        return "pendingCandidate";
    }

    // ================= APPROVE CANDIDATE =================

    @PostMapping("/approveCandidate")
    public ModelAndView approveCandidate(
            @RequestParam String aadhaar) {

        ModelAndView mv;

        Candidate c =
                candidateDao.getCandidatebyAdhar(aadhaar);

        if(c != null &&
           candidateDao.Approved(
                   aadhaar,
                   c.getUsername()
           )) {

            String pass =
                    c.getUsername() + "@1234";

            String text =

            "<div style='font-family:Arial; padding:20px; background:#f4f4f4'>" +

            "<div style='max-width:600px; margin:auto; background:white; padding:20px; border-radius:10px;'>" +

            "<h2 style='color:green;'>✅ Candidate Request Approved</h2>" +

            "<p>Dear <b>" + c.getUsername() + "</b>,</p>" +

            "<p>Your candidate registration request has been <b style='color:green;'>APPROVED</b>.</p>" +

            "<p>You can now login using the credentials below:</p>" +

            "<div style='background:#f9f9f9; padding:15px; border-radius:8px;'>" +

            "<p><b>Username:</b> " + c.getUsername() + "</p>" +

            "<p><b>Password:</b> " + pass + "</p>" +

            "</div>" +

            "<p style='color:red;'><b>⚠ Please change your password after first login.</b></p>" +

            "<br>" +

            "<p><b>Thank You,</b></p>" +

            "<p>Universal Informatics Team</p>" +

            "</div>" +

            "</div>";

            mailSender.sendMail(
                    c,
                    "Candidate Approved",
                    text
            );

            mv = new ModelAndView(
                    "pendingCandidate",
                    "msg",
                    "Candidate Approved Successfully"
            );

            mv.addObject("type", "success");

        } else {

            mv = new ModelAndView(
                    "pendingCandidate",
                    "msg",
                    "Something Went Wrong"
            );

            mv.addObject("type", "error");
        }

        return mv;
    }

    // ================= REJECT CANDIDATE =================

    @PostMapping("/rejectCandidate")
    public ModelAndView rejectCandidate(
            @RequestParam String aadhaar) {

        ModelAndView mv;

        Candidate c =
                candidateDao.getCandidatebyAdhar(aadhaar);

        if(c != null &&
           candidateDao.rejected(aadhaar)) {

            String text =

            "<div style='font-family:Arial; padding:20px; background:#f4f4f4'>" +

            "<div style='max-width:600px; margin:auto; background:white; padding:20px; border-radius:10px;'>" +

            "<h2 style='color:red;'>❌ Candidate Request Rejected</h2>" +

            "<p>Dear <b>" + c.getUsername() + "</b>,</p>" +

            "<p>We regret to inform you that your candidate registration request has been <b style='color:red;'>REJECTED</b>.</p>" +

            "<p>Please check your details or contact admin for more information.</p>" +

            "<br>" +

            "<p><b>Thank You,</b></p>" +

            "<p>Universal Informatics Team</p>" +

            "</div>" +

            "</div>";

            mailSender.sendMail(
                    c,
                    "Candidate Rejected",
                    text
            );

            mv = new ModelAndView(
                    "pendingCandidate",
                    "msg",
                    "Candidate Rejected Successfully"
            );

            mv.addObject("type", "success");

        } else {

            mv = new ModelAndView(
                    "pendingCandidate",
                    "msg",
                    "Something Went Wrong"
            );

            mv.addObject("type", "error");
        }

        return mv;
    }

    // ================= ADMIN DASHBOARD =================

    @GetMapping("/adminDashboard")
    public String dashboard(Model m) {

        m.addAttribute(
                "elections",
                electionDao.getAllElections()
        );

        return "adminhome";
    }

    // ================= VOTER HOME =================

    @GetMapping("/voterhome")
    public String voterhome(
            Model m,
            HttpSession session) {

        Voter voter =
                (Voter) session.getAttribute(
                        "loggedInVoter"
                );

        if(voter == null) {
            return "redirect:/login";
        }

        List<Election> activeElections =
                electionDao
                .getActiveElectionsByConstituency(
                        voter.getConstituency()
                );

        List<Candidate> candidates =
                candidateDao
                .getApprovedCandidatesByConstituency(
                        voter.getConstituency()
                );

        m.addAttribute(
                "activeElections",
                activeElections
        );

        m.addAttribute(
                "candidates",
                candidates
        );

        m.addAttribute(
                "votedCandidateName",
                voter.getVotedCandidateName()
        );

        return "voterhome";
    }

    // ================= CANDIDATE HOME =================

    @GetMapping("/candidatehome")
    public String candidatehome() {
        return "candidatehome";
    }

    // ================= LOGOUT =================

    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "login";
    }

    // ================= VOTE =================

    @PostMapping("/vote")
    public String castVote(
            @RequestParam String candidateId,
            HttpSession session) {

        Voter v =
                (Voter) session.getAttribute(
                        "loggedInVoter"
                );

        if(v == null) {
            return "redirect:/login";
        }

        Candidate votedCandidate =
                candidateDao.getCandidateById(candidateId);

        String electionType =
                votedCandidate.getElectionType();

        String votedElections =
                v.getVotedElectionIds();

        if(votedElections != null &&
           votedElections.contains(electionType)) {

            return "redirect:/voterhome";
        }

        candidateDao.addVote(candidateId);

        v.setVotedCandidateName(
                votedCandidate.getUsername()
        );

        if(votedElections == null ||
           votedElections.isEmpty()) {

            v.setVotedElectionIds(
                    electionType
            );

        } else {

            v.setVotedElectionIds(
                    votedElections
                    + ","
                    + electionType
            );
        }

        voterDao.updateVoter(v);

        session.setAttribute(
                "loggedInVoter",
                v
        );

        return "redirect:/voterhome";
    }

    // ================= RESULT =================

    @PostMapping("/showResult")
    public ModelAndView showResult(
            @RequestParam int electionId) {

        List<Candidate> result =
                candidateDao.getResultByElectionId(
                        electionId
                );

        ModelAndView mv =
                new ModelAndView();

        mv.addObject("result", result);

        mv.setViewName("result");

        return mv;
    }
    @GetMapping("/testjsp")
    public String testJsp() {
        return "login";
    }
}

