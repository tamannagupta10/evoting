<%@ page import="java.util.*" %>
<%@ page import="com.univ.pojo.Election" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Elections - Admin</title>
<link rel="stylesheet" href="css/evoting-styles.css">

<style>
.admin-layout {
  display: grid;
  grid-template-columns: 260px 1fr;
  min-height: 100vh;
}

.sidebar {
  background: var(--navy);
  padding: 24px;
  color: white;
}

.sidebar h2 {
  margin-bottom: 30px;
  color: var(--saffron);
}

.sidebar a {
  display: block;
  padding: 12px;
  margin-bottom: 10px;
  color: rgba(255,255,255,0.7);
  text-decoration: none;
  border-radius: 8px;
}

.sidebar a:hover {
  background: rgba(255,255,255,0.1);
  color: white;
}

.admin-content {
  padding: 30px;
  background: var(--off-white);
}

.admin-card {
  background: white;
  padding: 20px;
  border-radius: var(--radius);
  box-shadow: var(--shadow-sm);
  margin-bottom: 20px;
}

input, select {
  padding: 10px;
  margin: 10px 0;
  width: 100%;
  border-radius: 6px;
  border: 1px solid #ccc;
}

button {
  padding: 10px 16px;
  border: none;
  border-radius: 6px;
  cursor: pointer;
}

.add-btn { background: var(--navy); color: white; }
.start { background: var(--green); color: white; }
.end { background: orange; color: white; }
.delete { background: var(--red); color: white; }

/* TABLE */
.admin-table {
  width: 100%;
  background: white;
  border-radius: var(--radius);
  overflow: hidden;
  box-shadow: var(--shadow-sm);
}

.admin-table th, .admin-table td {
  padding: 14px;
}

.admin-table th {
  background: var(--navy);
  color: white;
}

.admin-table tr:nth-child(even) {
  background: var(--gray-100);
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
    <a href="#">Candidates</a>
    <a href="#">Results</a>
  </div>

  <!-- MAIN CONTENT -->
  <div class="admin-content">

    <h1>Elections Management</h1>

    <!-- ADD ELECTION -->
    <div class="admin-card">
      <h2>Create Election</h2>

      <form action="addElection" method="post">
        <input type="text" name="title" placeholder="Election Title" required>

        <label>Start Date</label>
        <input type="date" name="startDate" required>

        <label>End Date</label>
        <input type="date" name="endDate" required>
        
        <label>Select Constituency</label>
<select name="constituency" required>
    <option value="">-- Select Constituency --</option>
    <option value="Indore">Indore</option>
    <option value="Bhopal">Bhopal</option>
    <option value="Dhar">Dhar</option>
    <option value="Ujjain">Ujjain</option>
    <option value="Jabalpur">Jabalpur</option>
</select>
        

        <button type="submit" class="add-btn">Create Election</button>
      </form>
    </div>

    <!-- ELECTION LIST -->
    <h2>All Elections</h2>

    <table class="admin-table">
      <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Status</th>
        <th>Start</th>
        <th>End</th>
        <th>Constituency</th>
        <th>Actions</th>
      </tr>

      <%
        List<Election> list = (List<Election>) request.getAttribute("elections");

        if(list != null){
          for(Election e : list){
      %>
      <tr>
        <td><%= e.getElectionId() %></td>
        <td><%= e.getTitle() %></td>
        <td><%= e.getStatus() %></td>
        <td><%= e.getStartDate() %></td>
        <td><%= e.getEndDate() %></td>
        
       <td><%= e.getConstituency() %></td>

        <td>
          <form action="startElection" method="post" style="display:inline;">
            <input type="hidden" name="id" value="<%= e.getElectionId() %>">
            <button class="start">Start</button>
          </form>

          <form action="endElection" method="post" style="display:inline;">
            <input type="hidden" name="id" value="<%= e.getElectionId() %>">
            <button class="end">End</button>
          </form>

          <form action="deleteElection" method="post" style="display:inline;">
            <input type="hidden" name="id" value="<%= e.getElectionId() %>">
            <button class="delete">Delete</button>
          </form>
        </td>
      </tr>
      <%
          }
        }
      %>

    </table>

  </div>
</div>

</body>
</html>