<%@page import="com.univ.pojo.Candidate"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Pending Candidate Approvals</title>

<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/evoting-styles.css">

<style>
body {
    background: #0f172a;
    font-family: 'DM Sans', sans-serif;
    color: white;
}

.container {
    padding: 40px;
}

.title {
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 25px;
}

.table-container {
    background: rgba(255,255,255,0.05);
    border-radius: 16px;
    padding: 20px;
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    text-align: left;
    padding: 12px;
    font-size: 13px;
    color: #94a3b8;
    border-bottom: 1px solid rgba(255,255,255,0.1);
}

td {
    padding: 12px;
    font-size: 14px;
    border-bottom: 1px solid rgba(255,255,255,0.05);
    vertical-align: middle;
}

tr:hover {
    background: rgba(255,255,255,0.04);
}

.btn {
    padding: 6px 12px;
    border-radius: 8px;
    border: none;
    cursor: pointer;
    font-size: 12px;
}

.approve {
    background: #22c55e;
    color: white;
}

.reject {
    background: #ef4444;
    color: white;
}

.navbar {
    padding: 15px 40px;
    background: #020617;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-weight: bold;
    font-size: 18px;
}

.alert {
    padding: 14px 18px;
    border-radius: 10px;
    margin-bottom: 20px;
    font-size: 14px;
    font-weight: 500;
}

.alert-success {
    background: rgba(34,197,94,0.15);
    color: #22c55e;
    border: 1px solid #22c55e;
}

.alert-error {
    background: rgba(239,68,68,0.15);
    color: #ef4444;
    border: 1px solid #ef4444;
}

.dp-img {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    object-fit: cover;
    border: 2px solid rgba(255,255,255,0.2);
}

.party-symbol {
    width: 36px;
    height: 36px;
    object-fit: contain;
}

.badge {
    padding: 3px 8px;
    border-radius: 6px;
    font-size: 11px;
    font-weight: 600;
    background: rgba(99,102,241,0.2);
    color: #818cf8;
}
</style>

</head>
<body>

<%
String msg = (String) request.getAttribute("msg");
String type = (String) request.getAttribute("type");

if (msg != null) {
%>
<div class="alert <%= "success".equals(type) ? "alert-success" : "alert-error" %>">
    <%= msg %>
</div>
<%
}
%>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">🗳️ VoteSecure Admin</div>
    <a href="adminhome" style="color:white; text-decoration:none;">← Back</a>
</div>

<div class="container">

    <div class="title">Pending Candidate Approvals</div>

    <div class="table-container">
        <table>
            <tr>
                <th>#</th>
                <th>Photo</th>
                <th>Username</th>
                <th>Aadhaar</th>
                <th>Email</th>
                <th>Phone</th>
                <th>DOB</th>
                <th>Address</th>
                <th>State</th>
                <th>Constituency</th>
                <th>Party</th>
                <th>Symbol</th>
                <th>Role</th>
                <th>Actions</th>
            </tr>

            <%
            List<Candidate> lst = (List<Candidate>) request.getAttribute("pCandidate");
            if (lst != null && !lst.isEmpty()) {
                for (int i = 0; i < lst.size(); i++) {
                    Candidate c = lst.get(i);
            %>

            <tr>
                <td><%= i + 1 %></td>

                <td>
                    <% if (c.getDp()!= null && !c.getDp().isEmpty()) { %>
                        <img src="<%= request.getContextPath() %>/dp/<%= c.getDp() %>" alt="dp" class="dp-img">
                    <% } else { %>
                        <div style="width:40px;height:40px;border-radius:50%;background:rgba(255,255,255,0.1);
                             display:flex;align-items:center;justify-content:center;font-size:16px;">👤</div>
                    <% } %>
                </td>

                <td><%= c.getUsername() %></td>
                <td><%= c.getAadhaar() %></td>
                <td><%= c.getEmail() %></td>
                <td><%= c.getPhoneno() %></td>
                <td><%= c.getDob() %></td>
                <td><%= c.getAddress() %></td>
                <td><%= c.getState() %></td>
                <td><%= c.getConstituency() %></td>

                <td><span class="badge"><%= c.getPartyName() %></span></td>

                <td>
                    <% if (c.getPartySymbol() != null && !c.getPartySymbol().isEmpty()) { %>
                        <img src="<%= request.getContextPath() %>/party/<%= c.getPartySymbol() %>" alt="symbol" class="party-symbol">
                    <% } else { %>
                        <span style="color:#64748b;font-size:12px;">N/A</span>
                    <% } %>
                </td>

                <td><%= c.getRole() %></td>

                <td>
                    <form action="approveCandidate" method="post" style="display:inline;">
                        <input type="hidden" name="aadhaar" value="<%= c.getAadhaar() %>">
                        <button class="btn approve">Approve</button>
                    </form>

                    <form action="rejectCandidate" method="post" style="display:inline;">
                        <input type="hidden" name="aadhaar" value="<%= c.getAadhaar() %>">
                        <button class="btn reject">Reject</button>
                    </form>
                </td>
            </tr>

            <%
                }
            } else {
            %>
            <tr>
                <td colspan="14" style="text-align:center; padding:30px; color:#64748b;">
                    No pending candidates found.
                </td>
            </tr>
            <% } %>

        </table>
    </div>

</div>

</body>
</html>