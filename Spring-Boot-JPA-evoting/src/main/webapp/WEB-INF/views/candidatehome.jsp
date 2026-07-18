<%@page import="com.univ.pojo.Candidate"%>

<%
Candidate c = (Candidate) session.getAttribute("loggedInCandidate");

if(c == null)
{
    response.sendRedirect("login");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Election Commission of India — Candidate Portal</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Noto+Serif:ital,wght@0,400;0,600;0,700;1,400&family=Noto+Sans:wght@400;500;600&display=swap" rel="stylesheet" />
  <link rel="stylesheet"
href="<%= request.getContextPath() %>/css/candi.css">
</head>
<body>

  <!-- GOV TOP STRIP -->
  <div class="gov-strip">
    <div class="gov-strip-inner">
      <span class="gov-strip-left">
        <img class="ashoka" src="https://upload.wikimedia.org/wikipedia/commons/thumb/5/55/Emblem_of_India.svg/60px-Emblem_of_India.svg.png" alt="Emblem of India" />
         Government of India
      </span>
      <span class="gov-strip-right">
        <span class="strip-dot green"></span> Secure Portal 
      </span>
    </div>
  </div>

  <!-- HEADER -->
  <header class="site-header">
    <div class="header-inner">
      <div class="header-left">
        <div class="eci-logo">
          <div class="eci-seal">ECI</div>
          <div class="eci-text">
            <span class="eci-title">Election Commission of India</span>
            <span class="eci-sub">Candidate Management Portal</span>
          </div>
        </div>
      </div>
      <div class="header-right">
        <span class="header-ref">Ref No: ECI/2025/CDT/04821</span>
        <button class="header-logout" onclick="handleLogout()">Log Out</button>
      </div>
    </div>
    <!-- Nav bar -->
    <nav class="site-nav">
      <div class="site-nav-inner">
        <button type="button"
        class="nav-item active"
        data-tab="profile">
    My Profile
</button>
<button type="button" class="nav-item"
        data-tab="election"
        >
        Election Details
</button>

<button type="button" class="nav-item"
        data-tab="votes"
          >
        Vote Tally
</button>

<button type="button" class="nav-item"
        data-tab="security"
        >
        Security
</button>
      </div>
    </nav>
  </header>

  <!-- BREADCRUMB 
  <div class="breadcrumb-bar">
    <div class="bc-inner">
      <span>Home</span><span class="bc-sep">›</span>
      <span>Candidate Portal</span><span class="bc-sep">›</span>
      <span class="bc-active" id="bc-current">My Profile</span>
    </div>
  </div>-->

  <!-- MAIN CONTENT -->
  <main class="main-wrap">

    <!-- ══ PROFILE TAB ══ -->
    <div class="panel active" id="panel-profile">
      <div class="content-grid">

        <!-- Left: Candidate card -->
        <aside class="left-col">
          <div class="candidate-card">
            <div class="cc-header">
              <div class="cc-photo-wrap">
                <div class="cc-photo" id="cc-photo"></div>
                <div class="cc-photo-label">Candidate Photo</div>
              </div>
              <div class="cc-party-wrap">
                <div class="cc-party-sym" id="cc-sym"></div>
                <div class="cc-party-sym-label">Party Symbol</div>
              </div>
            </div>

            <div class="cc-body">
              <h2 class="cc-name" id="cc-name"><%= c.getUsername() %></h2>
              <p class="cc-role" id="cc-role">Candidate</p>
              <div class="cc-divider"></div>

              <div class="cc-meta-row">
                <span class="cc-meta-label">Party</span>
                <span class="cc-meta-val" id="cc-party"><%= c.getPartyName() %></span>
              </div>
              <div class="cc-meta-row">
                <span class="cc-meta-label">State</span>
                <span class="cc-meta-val" id="cc-state">Delhi</span>
              </div>
              <div class="cc-meta-row">
                <span class="cc-meta-label">Constituency</span>
                <span class="cc-meta-val" id="cc-const"><%= c.getConstituency() %></span>
              </div>
              <div class="cc-meta-row">
                <span class="cc-meta-label">Status</span>
                <span class="cc-status-badge" id="cc-status">Approved</span>
              </div>
              <div class="cc-meta-row">
                <span class="cc-meta-label">Voted</span>
                <span class="cc-meta-val" id="cc-voted">No</span>
              </div>
            </div>

            <div class="cc-footer">
              <div class="cc-id-label">Candidate ID</div>
              <div class="cc-id-val">ECI-CDT-2025-04821</div>
            </div>
          </div>
        </aside>

        <!-- Right: Personal details -->
        <div class="right-col">
          <div class="section-box">
            <div class="section-heading">
              <span class="sh-number">01</span>
              <span class="sh-title">Personal Information</span>
            </div>
            <table class="detail-table">
              <tr>
                <td class="dt-label">Full Name</td>
                <td class="dt-val" id="d-name"><%= c.getUsername() %></td>
              </tr>
              <tr>
                <td class="dt-label">Date of Birth</td>
                <td class="dt-val" id="d-dob"><%= c.getDob() %></td>
              </tr>
              <tr>
                <td class="dt-label">Email Address</td>
                <td class="dt-val" id="d-email"><%= c.getEmail() %></td>
              </tr>
              <tr>
                <td class="dt-label">Aadhaar Number</td>
                <td class="dt-val" id="d-address"><%= c.getAadhaar() %></td>
              </tr>
              <tr>
                <td class="dt-label">Residential Address</td>
                <td class="dt-val" id="d-address"><%= c.getAddress() %></td>
              </tr>
            </table>
          </div>

          <div class="notice-box">
            
            <div class="nb-text">
              To update personal information, submit Form EC-7B at your nearest District Election Office or contact ECI helpline at <strong>1950</strong>.
            </div>
          </div>
        </div>

      </div>
    </div>

    <!-- ══ ELECTION TAB ══ -->
    <div class="panel" id="panel-election">
      <div class="content-grid">
        <aside class="left-col">
          <div class="candidate-card">
            <div class="cc-header">
              <div class="cc-photo-wrap">
                <div class="cc-photo" id="el-photo">RK</div>
                <div class="cc-photo-label">Candidate Photo</div>
              </div>
              <div class="cc-party-wrap">
                <div class="cc-party-sym" id="el-sym">🌸</div>
                <div class="cc-party-sym-label">Party Symbol</div>
              </div>
            </div>
            <div class="cc-body">
              <h2 class="cc-name" id="el-name"><%= c.getUsername() %></h2>
              <p class="cc-role">Candidate</p>
            </div>
          </div>
        </aside>

        <div class="right-col">
          <div class="section-box">
            <div class="section-heading">
              <span class="sh-number">02</span>
              <span class="sh-title">Election &amp; Candidacy Details</span>
            </div>
            <table class="detail-table">
              <tr>
                <td class="dt-label">State / UT</td>
                <td class="dt-val" id="el-state">Delhi</td>
              </tr>
              <tr>
                <td class="dt-label">Constituency</td>
                <td class="dt-val" id="el-const">Central Delhi</td>
              </tr>
              <tr>
                <td class="dt-label">Party Affiliation</td>
                <td class="dt-val" id="el-party">National People's Party</td>
              </tr>
              <tr>
                <td class="dt-label">Designation / Role</td>
                <td class="dt-val" id="el-role">Candidate</td>
              </tr>
              <tr>
                <td class="dt-label">Nomination Status</td>
                <td class="dt-val"><span class="status-pill approved" id="el-approval">Approved</span></td>
              </tr>
              <tr>
                <td class="dt-label">Has Cast Vote</td>
                <td class="dt-val" id="el-voted">No</td>
              </tr>
            </table>
          </div>
        </div>
      </div>
    </div>

    <!-- ══ VOTES TAB ══ -->
    <div class="panel" id="panel-votes">
      <div class="section-box" style="max-width:860px;margin:0 auto;">
        <div class="section-heading">
          <span class="sh-number">03</span>
          <span class="sh-title">Vote Tally — <span id="vt-const">Central Delhi</span></span>
        </div>

        <!-- Big number row -->
        <div class="tally-hero">
          <div class="tally-num-block">
            <div class="tally-label">Votes Secured</div>
            <div class="tally-number" id="tally-num">0</div>
          </div>
          <div class="tally-divider"></div>
          <div class="tally-num-block">
            <div class="tally-label">Total Votes Cast</div>
            <div class="tally-number tally-secondary" id="tally-total">0</div>
          </div>
          <div class="tally-divider"></div>
          <div class="tally-num-block">
            <div class="tally-label">Vote Share</div>
            <div class="tally-number tally-secondary" id="tally-pct">0%</div>
          </div>
        </div>

        <!-- Bar -->
        <div class="vote-bar-section">
          <div class="vbs-label-row">
            <span id="vbs-name"><%= c.getUsername() %></span>
            <span id="vbs-pct-label">—</span>
          </div>
          <div class="vote-bar-track">
            <div class="vote-bar-fill" id="vote-bar"></div>
          </div>
          <div class="vbs-sub">Vote share within constituency</div>
        </div>

        <!-- Table -->
        <div class="tally-table-wrap">
          <table class="tally-table">
            <thead>
              <tr>
                <th>Description</th>
                <th>Count</th>
              </tr>
            </thead>
            <tbody>
              <tr class="tally-highlight">
                <td id="tt-your-name">Votes for <%= c.getUsername() %></td>
                <td id="tt-your-votes">—</td>
              </tr>
              <tr>
                <td>Votes for other candidates</td>
                <td id="tt-others">—</td>
              </tr>
              <tr class="tally-total-row">
                <td>Total valid votes cast</td>
                <td id="tt-total">—</td>
              </tr>
            </tbody>
          </table>
        </div>

        <div class="notice-box" style="margin-top:20px;">
          <div class="nb-icon">ℹ</div>
          <div class="nb-text">Data sourced from the Election Commission of India counting servers. Last updated: <strong id="tally-time">—</strong></div>
        </div>
      </div>
    </div>

    <!-- ══ SECURITY TAB ══ -->
    <div class="panel" id="panel-security">
      <div class="section-box" style="max-width:700px;">
        <div class="section-heading">
          <span class="sh-number">04</span>
          <span class="sh-title">Account &amp; Security</span>
        </div>

        <div class="notice-box warning-box" style="margin-bottom:20px;">
          <div class="nb-icon">⚠</div>
          <div class="nb-text">
            Your credentials are encrypted as per IT Act 2000. Do not share your password with anyone including ECI officials. Report suspicious activity to <strong>security@eci.gov.in</strong>.
          </div>
        </div>

        <table class="detail-table">
          <tr>
            <td class="dt-label">Username</td>
            <td class="dt-val" id="sec-user"><%= c.getUsername() %></td>
          </tr>
          <tr>
            <td class="dt-label">Password</td>
            <td class="dt-val"><span class="masked-val">••••••••••••</span></td>
          </tr>
          <tr>
            <td class="dt-label">Aadhaar (Masked)</td>
            <td class="dt-val"><span class="masked-val">XXXX XXXX 3452</span></td>
          </tr>
          <tr>
            <td class="dt-label">Account Status</td>
            <td class="dt-val"><span class="status-pill approved">Active</span></td>
          </tr>
          <tr>
            <td class="dt-label">Portal Access</td>
            <td class="dt-val">Candidate Portal (Read-only)</td>
          </tr>
        </table>
      </div>
    </div>

  </main>

  <!-- FOOTER -->
  <footer class="site-footer">
    <div class="footer-inner">
      <span>© 2025 Election Commission of India &nbsp;|&nbsp; Nirvachan Sadan, Ashoka Road, New Delhi — 110001</span>
      <span class="footer-right">Helpline: <strong>1950</strong> &nbsp;|&nbsp; eci.gov.in</span>
    </div>
  </footer>

  <script>
  window.contextPath = "<%= request.getContextPath() %>";

window.candidate = {
		

  username: "<%= c.getUsername() %>",
  aadhaar: "<%= c.getAadhaar() %>",
  email: "<%= c.getEmail() %>",
  phoneno: "<%= c.getPhoneno() %>",
  dob: "<%= c.getDob() %>",
  address: "<%= c.getAddress() %>",
  state: "<%= c.getState() %>",
  constituency: "<%= c.getConstituency() %>",
  role: "<%= c.getRole() %>",

  partyName: "<%= c.getPartyName() %>",

  hasVoted: <%= c.isHasVoted() %>,
  isApproved: "<%= c.getIsApproved() %>",

  dp: "<%= c.getDp() %>",
  partySymbol: "<%= c.getPartySymbol() %>",
  totalVotes: 0,
  totalConstituencyVotes: 0
};

</script>
  <script src="<%= request.getContextPath() %>/js/candi.js"></script>
</body>
</html>
