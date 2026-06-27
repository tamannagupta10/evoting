<%@page import="com.univ.pojo.Voter"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Pending Approvals</title>

<!-- Fonts -->
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">

<!-- Your Main CSS -->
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

.alert-success{
    background: rgba(34,197,94,0.15);
    color: #22c55e;
    border: 1px solid #22c55e;
}

.alert-error{
    background: rgba(239,68,68,0.15);
    color: #ef4444;
    border: 1px solid #ef4444;
}

</style>

</head>

<body>

<%
String msg = (String)request.getAttribute("msg");
String type = (String)request.getAttribute("type"); // success or error

if(msg != null){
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
    <a href="adminhome" style="color:white;text-decoration:none;">Back</a>
</div>

<div class="container">

    <div class="title">Pending Voters & Candidates Approval</div>

    <div class="table-container">

        <table>
            <tr>
                <th>#</th>
                <th>Username</th>
                <th>Aadhaar</th>
                <th>Address</th>
                <th>Constituency</th>
                <th>DOB</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Role</th>
                <th>State</th>
                <th>Actions</th>
            </tr>

            <%
            List<Voter> lst = (List<Voter>)request.getAttribute("pvoter");
            if(lst != null){
                for(int i = 0; i < lst.size(); i++){
                    Voter v = lst.get(i);
            %>

            <tr>
                <td><%=i+1%></td>
                <td><%=v.getUsername()%></td>
                <td><%=v.getAadhaar()%></td>
                <td><%=v.getAddress()%></td>
                <td><%=v.getConstituency()%></td>
                <td><%=v.getDob()%></td>
                <td><%=v.getEmail()%></td>
                <td><%=v.getPhoneno()%></td>
                <td><%=v.getRole()%></td>
                <td><%=v.getState()%></td>

                <td>
                    <form action="approveUser" method="post" style="display:inline;">
                        <input type="hidden" name="aadhaar" value="<%=v.getAadhaar()%>">
                        <button class="btn approve">Approve</button>
                    </form>

                    <form action="rejectUser" method="post" style="display:inline;">
                        <input type="hidden" name="aadhaar" value="<%=v.getAadhaar()%>">
                        <button class="btn reject">Reject</button>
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