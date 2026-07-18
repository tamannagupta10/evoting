<%@ page import="java.util.*" %>
<%@ page import="com.univ.pojo.Election" %>
<%@ page import="com.univ.pojo.Voter" %>
<%@ page import="com.univ.pojo.Candidate" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<link rel="stylesheet" href="css/evoting-styles.css">

<style>
.admin-layout {
  display: grid;
  grid-template-columns: 260px 1fr;
  min-height: 100vh;
}

/* SIDEBAR */
.sidebar {
  background: linear-gradient(180deg, #0a1f44, #162d5a);
  padding: 24px;
  color: white;
}

.sidebar h2 {
  margin-bottom: 30px;
  color: #ff9933;
}

.sidebar a {
  display: block;
  padding: 12px;
  margin-bottom: 10px;
  color: rgba(255,255,255,0.75);
  text-decoration: none;
  border-radius: 8px;
  transition: 0.3s;
}

.sidebar a:hover {
  background: rgba(255,153,51,0.15);
  color: #ff9933;
  transform: translateX(4px);
}

/* MAIN */
.admin-content {
  padding: 30px;
  background: #f4f7fb;
}

/* CARDS */
.card-grid {
  display: grid;
  grid-template-columns: repeat(4,1fr);
  gap: 20px;
  margin-bottom: 30px;
}

.admin-card {
  background: white;
  padding: 20px;
  border-radius: 12px;
  box-shadow: 0 6px 20px rgba(0,0,0,0.08);
  text-align: center;
  border-top: 4px solid #ff9933;
}

.admin-card h3 {
  font-size: 14px;
  color: #666;
}

.admin-card p {
  font-size: 24px;
  font-weight: bold;
}

/* TABLE */
.admin-table {
  width: 100%;
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 6px 20px rgba(0,0,0,0.08);
}

.admin-table th, .admin-table td {
  padding: 14px;
  text-align: center;
}

.admin-table th {
  background: linear-gradient(90deg, #0a1f44, #162d5a);
  color: white;
}

.admin-table tr:nth-child(even) {
  background: #f9fafc;
}

.admin-table tr:hover {
  background: rgba(255,153,51,0.08);
}
</style>
</head>

<body>

<div class="admin-layout">

  <!-- SIDEBAR -->
  <div class="sidebar">
    <h2>Admin Panel</h2>
    <a href="adminDashboard">Dashboard</a>
    <a href="pendingVoters">Pending Voters</a>
    <a href="elections">Elections</a>
    <a href="pendingCandidate">Candidates</a>
    <a href="#">Results</a>
  </div>

  <!-- MAIN CONTENT -->
  <div class="admin-content">

    <h1>Admin Dashboard</h1>

    <%
      List<Election> elections = (List<Election>) request.getAttribute("elections");
      List<Voter> voters = (List<Voter>) request.getAttribute("voters");
      List<Candidate> candidates = (List<Candidate>) request.getAttribute("pendingCandidates");

      int totalUsers = (voters != null) ? voters.size() : 0;
      int totalElections = (elections != null) ? elections.size() : 0;

      int active = 0;
      if(elections != null){
        for(Election e : elections){
          if("ACTIVE".equals(e.getStatus())){
            active++;
          }
        }
      }
    %>

    <!-- STATS -->
    <div class="card-grid">
      <div class="admin-card">
        <h3>Total Users</h3>
        <p><%= totalUsers %></p>
      </div>

      <div class="admin-card">
        <h3>Total Elections</h3>
        <p><%= totalElections %></p>
      </div>

      <div class="admin-card">
        <h3>Active Elections</h3>
        <p><%= active %></p>
      </div>

      <div class="admin-card">
        <h3>Total Votes</h3>
        <p>--</p>
      </div>
    </div>

    <!-- USERS TABLE -->
    <h2>Users</h2>

    <table class="admin-table">
      <tr>
        <th>Aadhaar</th>
        <th>Name</th>
        <th>Email</th>
      </tr>

      <%
        if(voters != null && !voters.isEmpty()){
          for(Voter v : voters){
      %>
      <tr>
        <td><%= v.getAadhaar() %></td>
        <td><%= v.getUsername() %></td>
        <td><%= v.getEmail() %></td>
      </tr>
      <%
          }
        } else {
      %>
      <tr>
        <td colspan="3">No Users Found</td>
      </tr>
      <%
        }
      %>
    </table>

    <br><br>
    
    <br><br>

<h2>Pending Candidates</h2>

<table class="admin-table">
  <tr>
    <th>Aadhaar</th>
    <th>Name</th>
    <th>Email</th>
    <th>Party</th>
  </tr>

  <%
    if(candidates != null && !candidates.isEmpty()){
      for(Candidate c : candidates){
  %>
  <tr>
    <td><%= c.getAadhaar() %></td>
    <td><%= c.getUsername() %></td>
    <td><%= c.getEmail() %></td>
    <td><%= c.getPartyName() %></td>
  </tr>
  <%
      }
    } else {
  %>
  <tr>
    <td colspan="4">No Pending Candidates</td>
  </tr>
  <%
    }
  %>
</table>

    <!-- ELECTIONS TABLE -->
    <h2>Elections</h2>

    <table class="admin-table">
      <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Status</th>
        <th>Start</th>
        <th>End</th>
      </tr>

      <%
        if(elections != null && !elections.isEmpty()){
          for(Election e : elections){
      %>
      <tr>
        <td><%= e.getElectionId() %></td>
        <td><%= e.getTitle() %></td>
        <td><%= e.getStatus() %></td>
        <td><%= e.getStartDate() %></td>
        <td><%= e.getEndDate() %></td>
      </tr>
      <%
          }
        } else {
      %>
      <tr>
        <td colspan="5">No Elections Found</td>
      </tr>
      <%
        }
      %>
    </table>

  </div>
</div>

</body>
</html>