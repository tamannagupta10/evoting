<%@page import="com.univ.pojo.Voter"%>

<%
    Voter v = (Voter) session.getAttribute("loggedInVoter");
    //String dp=(String) session.getAttribute("dp");

    if(v == null){
        response.sendRedirect("login");
        return;
    }
    
   
%>
<!DOCTYPE html>
<%@page import="com.univ.pojo.Election"%>
<%@page import="java.util.List"%>
<html lang="en">
<head>
<style>
.vote-btn {
  background: linear-gradient(135deg, #C9A84C, #f4d06f);
  color: #1a1a1a;
  border: none;
  padding: 10px 18px;
  border-radius: 25px;
  font-weight: 600;
  font-size: 14px;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 6px;
  box-shadow: 0 4px 12px rgba(201,168,76,0.3);
  transition: all 0.3s ease;
}

.vote-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 18px rgba(201,168,76,0.5);
  background: linear-gradient(135deg, #b8963f, #eac45c);
}

.vote-btn:active {
  transform: scale(0.96);
}

.vote-btn:disabled {
  background: #ccc;
  cursor: not-allowed;
  box-shadow: none;
}
.already-voted{
    background: #d4edda;
    color: #155724;
    padding: 10px 18px;
    border-radius: 25px;
    font-weight: 600;
    display: inline-block;
    margin-top: 10px;
}
</style>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Voter Dashboard | E-Voting System</title>
  <link rel="preconnect" href="https://fonts.googleapis.com"/>
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin/>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"/>
  <link rel="stylesheet" href="css/voter-dashboard.css"/>
</head>
<body>

  <!-- ── TOP NAV ── -->
  <header class="topbar">
    <div class="topbar__brand">
      <div class="topbar__logo">
        <svg width="22" height="22" viewBox="0 0 22 22" fill="none">
          <polygon points="11,2 20,8 20,14 11,20 2,14 2,8" stroke="#C9A84C" stroke-width="1.5" fill="none"/>
          <circle cx="11" cy="11" r="3" fill="#C9A84C"/>
        </svg>
      </div>
      <span class="topbar__name">E-Vote India</span>
    </div>
    <nav class="topbar__nav">
      <a href="#" class="nav-link active">Dashboard</a>
      <a href="#" class="nav-link">Elections</a>
      <a href="#" class="nav-link">History</a>
    </nav>
    <div class="topbar__actions">
      <button class="btn-icon" id="notifBtn" title="Notifications">
        <svg width="18" height="18" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8">
          <path d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6 6 0 10-12 0v3.159c0 .538-.214 1.055-.595 1.436L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9"/>
        </svg>
        <span class="notif-dot" id="notifDot"></span>
      </button>
      <div class="avatar" id="avatarBtn">
    <img 
src="<%= request.getContextPath() %>/resources/dp/<%= v.getDp() %>"
alt="DP"
style="width:40px;height:40px;border-radius:50%;">
        
</div>
    </div>
  </header>

  <!-- ── HERO BANNER ── 
  <section class="hero" id="heroBanner">
    <div class="hero__inner">
      <div class="hero__tag" id="electionTag">Active Election</div>
      <h1 class="hero__title" id="heroTitle">General Elections 2026</h1>
      <p class="hero__sub" id="heroSub">Your vote shapes the nation. Cast it with confidence.</p>
      <div class="hero__meta" id="heroMeta">
        <span class="meta-pill">
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/></svg>
          Closes: <strong>Dec 15, 2024</strong>
        </span>
        <span class="meta-pill">
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 00-3-3.87M16 3.13a4 4 0 010 7.75"/></svg>
          12 Candidates
        </span>
      </div>
      <button class="btn-vote" id="castVoteBtn">Cast Your Vote</button>
    </div>
    <div class="hero__deco" aria-hidden="true">
      <div class="deco-ring deco-ring--1"></div>
      <div class="deco-ring deco-ring--2"></div>
      <div class="deco-circle"></div>
    </div>
  </section>-->

  <!-- ── MAIN CONTENT ── -->
  <main class="main">

    <!-- STATUS CARDS -->
    <section class="cards-row" id="statusCards">
      <div class="stat-card" data-delay="0">
        <div class="stat-card__icon stat-card__icon--blue">
          <svg width="20" height="20" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8"><path d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
        </div>
        <div class="stat-card__body">
          <p class="stat-card__label">Voter Status</p>
          <p class="stat-card__value" id="voterStatus"><%= v.getIsApproved() %></p>
        </div>
        <span class="stat-card__badge badge--green" id="statusBadge">Active</span>
      </div>

      <div class="stat-card" data-delay="80">
        <div class="stat-card__icon stat-card__icon--gold">
          <svg width="20" height="20" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8"><rect x="3" y="4" width="18" height="18" rx="2"/><path d="M16 2v4M8 2v4M3 10h18"/></svg>
        </div>
        <div class="stat-card__body">
          <p class="stat-card__label">Elections Participated</p>
          <p class="stat-card__value" id="electionsCount">3</p>
        </div>
      </div>

      <div class="stat-card" data-delay="160">
        <div class="stat-card__icon stat-card__icon--teal">
          <svg width="20" height="20" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8"><path d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/></svg>
        </div>
        <div class="stat-card__body">
          <p class="stat-card__label">Current Election</p>
          <p class="stat-card__value" id="currentElection">
    <%= v.isHasVoted() ? "Voted" : "Not Voted" %>
</p>
        </div>
        <span class="stat-card__badge badge--amber" id="votedBadge">Pending</span>
      </div>

      <div class="stat-card" data-delay="240">
        <div class="stat-card__icon stat-card__icon--purple">
          <svg width="20" height="20" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="1.8"><path d="M10 6H5a2 2 0 00-2 2v9a2 2 0 002 2h14a2 2 0 002-2V8a2 2 0 00-2-2h-5m-4 0V5a2 2 0 114 0v1m-4 0a2 2 0 104 0M9 14h6"/></svg>
        </div>
        <div class="stat-card__body">
          <p class="stat-card__label">Voter ID</p>
          <p class="stat-card__value voter-id" id="displayVoterId"><%= v.getAadhaar() %></p>
        </div>
      </div>
    </section>

    <!-- TWO COLUMNS -->
    <div class="columns">

      <!-- LEFT: VOTER PROFILE -->
      <section class="panel" id="profilePanel">
        <div class="panel__header">
          <h2 class="panel__title">Your Profile</h2>
          <button class="btn-text" id="editProfileBtn">Edit</button>
        </div>
        <div class="profile-card">
          <div class="profile-card__avatar">
         <img src="/dp/<%= v.getDp() %>"
     alt="Profile"
     style="width:100%; height:100%; border-radius:50%; object-fit:cover;">
</div>
          <div class="profile-card__info">
            <h3 class="profile-name" id="profileName"><%= v.getUsername() %></h3>
            <p class="profile-role">Registered Voter</p>
          </div>
        </div>
        <div class="profile-fields">
          <div class="field-row">
            <span class="field-label">Email</span>
            <span class="field-val" id="profileEmail"><%= v.getEmail() %></span>
          </div>
          <div class="field-row">
            <span class="field-label">Phone</span>
            <span class="field-val" id="profilePhone"><%= v.getPhoneno() %></span>
          </div>
          <div class="field-row">
            <span class="field-label">State</span>
            <span class="field-val" id="profileState"><%= v.getState() %></span>
          </div>
          <div class="field-row">
            <span class="field-label">Date of Birth</span>
            <span class="field-val" id="profileDob"><%= v.getDob() %></span>
          </div>
          <div class="field-row">
            <span class="field-label">Address</span>
            <span class="field-val" id="profileAddress"><%= v.getAddress() %></span>
          </div>
        </div>
        <button onclick="window.location.href='logout'" class="btn-outline">
          <svg width="16" height="16" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1"/></svg>
          Sign Out
        </button>
      </section>

      <!-- RIGHT: ELECTIONS + ACTIVITY -->
      <div class="right-col">

        <!-- Active Elections -->
        <section class="panel" id="electionsPanel">
          <div class="panel__header">
            <h2 class="panel__title">Active Elections</h2>
            <span class="badge badge--blue" id="activeCount">1 Active</span>
          </div>
          <div class="elections-list">

<%
List<Election> elections =(List<Election>)request.getAttribute("activeElections");
  if(elections != null && !elections.isEmpty()){
    for(Election e : elections){
%>

  <div class="election-card">
    <h3><%= e.getTitle() %></h3>
    <p>Ends: <%= e.getEndDate() %></p>

   <%
if(!v.isHasVoted()){
%>

<form action="CandidateList" method="post">

    <input 
        type="hidden"
        name="electionId"
        value="<%= e.getElectionId() %>"
    >

    <input 
        type="submit"
        value="Vote Now"
        class="vote-btn"
    >

</form>

<%
}
else{
%>

<div class="already-voted">
     Already Voted
</div>

<%
}
%> </div>

<style>

.vote-btn {
  background: linear-gradient(135deg, #C9A84C, #f4d06f);
  color: #1a1a1a;
  border: none;
  padding: 10px 18px;
  border-radius: 25px;
  font-weight: 600;
  font-size: 14px;
  cursor: pointer;
  box-shadow: 0 4px 12px rgba(201,168,76,0.3);
  transition: all 0.3s ease;
  appearance: none;
}

.vote-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 18px rgba(201,168,76,0.5);
  background: linear-gradient(135deg, #b8963f, #eac45c);
}

.vote-btn:active {
  transform: scale(0.96);
}

</style>


<%
    }
  } else {
%>
  <p>No Active Elections</p>
<%
  }
%>

</div>
          
        </section>

        <!-- Voting History -->
        <section class="panel" id="historyPanel">
          <div class="panel__header">
            <h2 class="panel__title">Voting History</h2>
          </div>
          <div class="history-list" id="historyList">

<%
String votedCandidate =
(String) request.getAttribute("votedCandidateName");

if(votedCandidate != null)
{
%>

    <div class="history-card">
        <h3>You Voted For</h3>
        <p><%= votedCandidate %></p>
    </div>

<%
}
else
{
%>

    <p>No Voting History Found</p>

<%
}
%>

</div>
        </section>

      </div>
    </div>

  </main>

  <!-- ── VOTE MODAL ── -->
  <div class="modal-backdrop" id="voteModal" role="dialog" aria-modal="true" aria-labelledby="modalTitle">
    <div class="modal">
      <div class="modal__header">
        <h2 class="modal__title" id="modalTitle">Cast Your Vote</h2>
        <button class="modal__close" id="modalClose" aria-label="Close">
          <svg width="18" height="18" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2"><path d="M6 18L18 6M6 6l12 12"/></svg>
        </button>
      </div>
      <p class="modal__sub">Select a candidate for <strong id="modalElectionName">General Elections 2024</strong></p>
      <div class="candidates-grid" id="candidatesGrid">
        <!-- injected by JS -->
      </div>
      <div class="modal__actions">
        <button class="btn-ghost" id="modalCancelBtn">Cancel</button>
        <button class="btn-primary" id="confirmVoteBtn" disabled>Confirm Vote</button>
      </div>
    </div>
  </div>

  <!-- ── TOAST ── -->
  <div class="toast" id="toast" role="alert"></div>

  <script src="js/voter-dashboard.js"></script>
</body>
</html>
