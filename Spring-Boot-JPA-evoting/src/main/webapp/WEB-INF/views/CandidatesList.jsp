<%@page import="java.util.List"%>
<%@page import="com.univ.pojo.Candidate"%>

<%
List<Candidate> candidates =
(List<Candidate>)request.getAttribute("candidates");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cast Your Vote</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{
    background: radial-gradient(circle at top, #111827, #0b0f1a, #000);
    min-height:100vh;
    padding:40px 20px;
    color:white;
}

/* HEADER */
.page-title{
    text-align:center;
    font-size:36px;
    font-weight:700;
    color:#f4d06f;
}

.page-sub{
    text-align:center;
    color:#9ca3af;
    margin-top:8px;
    margin-bottom:35px;
    font-size:14px;
}

/* GRID */
.candidate-wrapper{
    max-width:1200px;
    margin:auto;
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(260px,1fr));
    gap:20px;
}

/* CARD */
.candidate-card{
    background:rgba(255,255,255,0.04);
    border:1px solid rgba(255,255,255,0.08);
    border-radius:18px;
    padding:18px;
    backdrop-filter:blur(14px);
    transition:0.3s ease;
    position:relative;
}

.candidate-card:hover{
    transform:translateY(-6px);
    box-shadow:0 12px 30px rgba(0,0,0,0.5);
    border:1px solid rgba(244,208,111,0.3);
}

/* BADGE */
.party-badge{
    position:absolute;
    top:12px;
    right:12px;
    background:#f4d06f;
    color:#111;
    font-size:10px;
    font-weight:700;
    padding:5px 10px;
    border-radius:15px;
}

/* TOP */
.top-section{
    display:flex;
    gap:12px;
    align-items:center;
    margin-bottom:14px;
}

.dp{
    width:65px;
    height:65px;
    border-radius:50%;
    object-fit:cover;
    border:3px solid #f4d06f;
}

.name{
    font-size:18px;
    font-weight:700;
}

.role{
    font-size:12px;
    color:#f4d06f;
}

/* SYMBOL */
.symbol-img{
    width:45px;
    height:45px;
    object-fit:contain;
    background:white;
    padding:4px;
    border-radius:8px;
    margin-top:6px;
}

/* DETAILS */
.details{
    margin-top:10px;
}

.detail-row{
    display:flex;
    justify-content:space-between;
    padding:8px 0;
    border-bottom:1px solid rgba(255,255,255,0.06);
}

.label{
    font-size:12px;
    color:#9ca3af;
}

.value{
    font-size:12px;
    font-weight:500;
    text-align:right;
    max-width:55%;
}

/* BUTTON */
.vote-btn{
    width:100%;
    margin-top:14px;
    padding:10px;
    border:none;
    border-radius:25px;
    background:linear-gradient(135deg,#f4d06f,#c9a84c);
    color:#111;
    font-size:14px;
    font-weight:700;
    cursor:pointer;
    transition:0.2s;
}

.vote-btn:hover{
    transform:scale(1.03);
    box-shadow:0 10px 20px rgba(244,208,111,0.3);
}

.no-data{
    text-align:center;
    margin-top:80px;
    font-size:22px;
    color:#9ca3af;
}

/*/////////*/
.candidate-wrapper{
    max-width:1000px;   /* pehle 1200px tha */
    margin:auto;
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(240px,1fr));
    gap:18px;
}

.candidate-card{
    padding:15px;   /* pehle 18px */
    border-radius:16px;
}

.dp{
    width:58px;
    height:58px;
}

.name{
    font-size:16px;
}

</style>
</head>

<body>

<h1 class="page-title">Cast Your Vote</h1>
<p class="page-sub">Choose your leader carefully</p>

<div class="candidate-wrapper">

<%
if(candidates != null && !candidates.isEmpty())
{
    for(Candidate c : candidates)
    {
%>

<div class="candidate-card">

    <div class="party-badge">
        <%= c.getPartyName() %>
    </div>

    <div class="top-section">

        <img class="dp"
            src="<%= request.getContextPath() %>/resources/dp/<%= c.getDp() %>">

        <div>
            <div class="name"><%= c.getUsername() %></div>
            <div class="role">Candidate</div>

            <img class="symbol-img"
                src="<%= request.getContextPath() %>/resources/dp/<%= c.getPartySymbol() %>">
        </div>

    </div>

    <div class="details">

        <div class="detail-row">
            <span class="label">Constituency</span>
            <span class="value"><%= c.getConstituency() %></span>
        </div>

        <div class="detail-row">
            <span class="label">State</span>
            <span class="value"><%= c.getState() %></span>
        </div>

        <div class="detail-row">
            <span class="label">Phone</span>
            <span class="value"><%= c.getPhoneno() %></span>
        </div>

    </div>

    <form action="vote" method="post">
        <input type="hidden" name="candidateId" value="<%= c.getAadhaar() %>">
        <button class="vote-btn">Vote Now</button>
    </form>

</div>

<%
    }
}
else
{
%>

<div class="no-data">No Candidates Available</div>

<%
}
%>

</div>

</body>
</html>