<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>VoteSecure India — National E-Voting Portal</title>

  <!-- Google Fonts -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link
    href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;800&family=DM+Sans:wght@300;400;500;600;700&family=JetBrains+Mono:wght@400;600&display=swap"
    rel="stylesheet"
  >

  <!-- Stylesheet -->
  <link rel="stylesheet" href="css/evoting-styles.css">
</head>
<body>
<style>

.toast{
position:fixed;
top:90px;
right:30px;
display:flex;
align-items:center;
gap:14px;
padding:16px 22px;
border-radius:10px;
color:white;
font-weight:600;
font-size:14px;
box-shadow:0 10px 35px rgba(0,0,0,0.25);
z-index:9999;
animation:toastSlide .4s ease;
max-width:350px;
}

/* success */

.toast.success{
background:linear-gradient(135deg,#16A96F,#22C98A);
}

/* error */

.toast.error{
background:linear-gradient(135deg,#E53E3E,#FC8181);
}

.toast-icon{
font-size:18px;
font-weight:bold;
}

.toast-message{
flex:1;
}

.toast-close{
cursor:pointer;
font-size:20px;
opacity:.7;
}

.toast-close:hover{
opacity:1;
}

@keyframes toastSlide{
from{
transform:translateX(100%);
opacity:0;
}
to{
transform:translateX(0);
opacity:1;
}
}
</style>
<% String msg = (String)request.getAttribute("msg"); %>
<% String type = (String)request.getAttribute("type"); %>

<% if(msg != null){ %>

<div class="toast <%= type %>" id="toastMsg">

    <div class="toast-icon">
        <% if("success".equals(type)){ %>
            ✔
        <% } else { %>
            ✖
        <% } %>
    </div>

    <div class="toast-message">
        <%= msg %>
    </div>

    <div class="toast-close" onclick="closeToast()">×</div>

</div>


<% } %>

<script>

function closeToast(){
    document.getElementById("toastMsg").style.display="none";
}

setTimeout(function(){
    let toast = document.getElementById("toastMsg");
    if(toast){
        toast.style.display="none";
    }
},4000);

</script>




<!-- ACCENT BAR (tricolor) -->
<div class="accent-bar"></div>

<!-- BREAKING NEWS TICKER -->
<div class="ticker-wrap">
  <div class="ticker-inner">
    <span class="ticker-item">General Election 2025 — Voter Registration Open Until April 30</span>
    <span class="ticker-item">New Feature: Biometric Verification Now Available for All Registered Voters</span>
    <span class="ticker-item">State Assembly Elections — Candidate Filing Deadline: May 15</span>
    <span class="ticker-item">System Maintenance: March 22, 2:00 AM – 4:00 AM IST</span>
    <span class="ticker-item">Result Declaration: Rajya Sabha By-Elections — April 10</span>
  </div>
</div>

<!-- ══════════════════════════════════════════════════
     1. NAVBAR
══════════════════════════════════════════════════ -->
<nav class="navbar">
  <div class="nav-inner">

    <!-- Logo -->
    <a href="#" class="nav-logo">
      <div class="nav-logo-icon">🗳️</div>
      <div class="nav-logo-text">
        <div class="brand">VoteSecure</div>
        <div class="tagline">National E-Voting Portal</div>
      </div>
    </a>

    <!-- Nav Links -->
    <ul class="nav-links">
      <li><a href="#elections">Elections</a></li>
      <li><a href="#how">How It Works</a></li>
      <li><a href="#candidates">Candidates</a></li>
      <li><a href="#results">Results</a></li>
      <li><a href="#contact">Support</a></li>
    </ul>

    <!-- Role Login Buttons -->
    <div class="nav-actions">
      <a href="login" class="nav-btn nav-btn-voter">Login</a>
      
    </div>

    <!-- Mobile Hamburger -->
    <div class="hamburger" onclick="toggleMenu()">
      <span></span><span></span><span></span>
    </div>

  </div>
</nav>

<!-- ══════════════════════════════════════════════════
     2. HERO
══════════════════════════════════════════════════ -->
<section class="hero">
  <div class="hero-grid"></div>
  <div class="hero-orb1"></div>
  <div class="hero-orb2"></div>

  <div class="hero-content">

    <!-- Trust Badge -->
    <div class="hero-badge">
      <span class="dot"></span>
      Certified by Election Commission of India &nbsp;·&nbsp; ISO 27001:2022
    </div>

    <!-- Headline -->
    <h1 class="hero-title">
      Your Vote.<br>
      <span>Your Voice.</span><br>
      <em>Secured Forever.</em>
    </h1>

    <p class="hero-sub">
      India's most trusted digital election platform. Cast your vote securely
      from anywhere, anytime — protected by military-grade encryption, blockchain
      audit trails, and biometric verification.
    </p>

    <!-- CTA Buttons -->
    <div class="hero-ctas">
      <a href="#" class="btn btn-primary" style="font-size:16px;padding:15px 32px;">
        🗳️ Cast Your Vote
      </a>
      <a href="reg" class="btn btn-saffron" style="font-size:16px;padding:15px 32px;">
        📋 Register Now
      </a>
      <a href="#how" class="btn btn-ghost-white" style="font-size:16px;padding:15px 32px;">
        ▶ How It Works
      </a>
    </div>

    <!-- Stats Row -->
    <div class="hero-stats">
      <div>
        <div class="hero-stat-val">94<span>M+</span></div>
        <div class="hero-stat-lbl">Registered Voters</div>
      </div>
      <div class="hero-divider"></div>
      <div>
        <div class="hero-stat-val">2.8<span>K</span></div>
        <div class="hero-stat-lbl">Active Constituencies</div>
      </div>
      <div class="hero-divider"></div>
      <div>
        <div class="hero-stat-val">99<span>.9%</span></div>
        <div class="hero-stat-lbl">System Uptime</div>
      </div>
      <div class="hero-divider"></div>
      <div>
        <div class="hero-stat-val">0</div>
        <div class="hero-stat-lbl">Breaches to Date</div>
      </div>
    </div>

  </div><!-- /.hero-content -->

  <!-- Floating Trust Cards (desktop only) -->
  <div class="hero-trust">
    <div class="trust-card">
      <span class="trust-icon">🔐</span>
      <div>
        <div class="trust-title">End-to-End Encrypted</div>
        <div class="trust-desc">256-bit AES encryption on all ballots</div>
      </div>
    </div>
    <div class="trust-card">
      <span class="trust-icon">⛓️</span>
      <div>
        <div class="trust-title">Blockchain Audit Trail</div>
        <div class="trust-desc">Immutable vote records, publicly verifiable</div>
      </div>
    </div>
    <div class="trust-card">
      <span class="trust-icon">🏛️</span>
      <div>
        <div class="trust-title">ECI Certified</div>
        <div class="trust-desc">Approved by Election Commission of India</div>
      </div>
    </div>
    <div class="trust-card">
      <span class="trust-icon">👁️</span>
      <div>
        <div class="trust-title">Real-Time Monitoring</div>
        <div class="trust-desc">24/7 security operations center</div>
      </div>
    </div>
  </div>

</section>

<!-- ══════════════════════════════════════════════════
     3. ROLE CARDS
══════════════════════════════════════════════════ -->
<section class="section roles">
  <div class="container">

    <div class="section-header">
      <span class="section-label">Platform Roles</span>
      <h2 class="section-title">One Platform. Three Portals.</h2>
      <p class="section-sub">Every stakeholder in the democratic process has a dedicated, secure space on VoteSecure.</p>
    </div>

    <div class="roles-grid">

      <!-- Admin -->
      <div class="role-card role-card-admin">
        <div class="role-icon">⚙️</div>
        <div class="role-title">Administrator</div>
        <p class="role-desc">Full control over election lifecycle — from setup to result declaration. Manage constituencies, candidates, and voter rolls.</p>
        <ul class="role-features">
          <li>Create &amp; manage elections</li>
          <li>Candidate approval workflow</li>
          <li>Real-time result monitoring</li>
          <li>Audit logs &amp; compliance reports</li>
          <li>User role management</li>
        </ul>
        <button class="role-btn">Admin Portal →</button>
      </div>

      <!-- Voter -->
      <div class="role-card role-card-voter">
        <div class="role-icon">🗳️</div>
        <div class="role-title">Voter</div>
        <p class="role-desc">Verify your identity once, and cast your vote securely. Check registration status, view your voting history.</p>
        <ul class="role-features">
          <li>Biometric voter verification</li>
          <li>Secure ballot casting</li>
          <li>Election calendar &amp; reminders</li>
          <li>Candidate comparison tool</li>
          <li>Vote receipt &amp; confirmation</li>
        </ul>
        <button class="role-btn">Voter Portal →</button>
      </div>

      <!-- Candidate -->
      <div class="role-card role-card-candidate">
        <div class="role-icon">🏅</div>
        <div class="role-title">Candidate</div>
        <p class="role-desc">File nominations, upload documents, track approval status, and view live election results for your constituency.</p>
        <ul class="role-features">
          <li>Online nomination filing</li>
          <li>Document submission portal</li>
          <li>Application status tracker</li>
          <li>Live constituency results</li>
          <li>Campaign compliance reporting</li>
        </ul>
        <button class="role-btn">Candidate Portal →</button>
      </div>

    </div><!-- /.roles-grid -->
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     4. UPCOMING ELECTIONS
══════════════════════════════════════════════════ -->
<section class="section elections" id="elections">
  <div class="container">

    <div class="section-header">
      <span class="section-label">Upcoming Elections</span>
      <h2 class="section-title">Democracy in Motion</h2>
      <p class="section-sub">
        Stay informed about upcoming elections in your region. Voting windows open automatically on schedule.
      </p>
    </div>

    <%@ page import="java.util.*" %>
    <%@ page import="com.univ.pojo.Election" %>

    <div class="elections-grid">

    <%
    List<Election> list = (List<Election>) request.getAttribute("elections");

    if(list != null && !list.isEmpty()){
        for(Election e : list){
    %>

      <div class="election-card">
        <div class="election-header">
          <div>
            <div style="font-size:11px;color:var(--gray-400);margin-bottom:4px;letter-spacing:1px;">
              LIVE ELECTION
            </div>
            <div style="font-size:13px;font-weight:700;color:var(--navy);">
              <%= e.getTitle() %>
            </div>
          </div>
          <span class="tag tag-green">● LIVE</span>
        </div>

        <div class="election-body">
          <div class="election-meta">
            📅 Start: <strong><%= e.getStartDate() %></strong>
          </div>

          <div class="election-meta">
            ⏳ End: <strong><%= e.getEndDate() %></strong>
          </div>
        </div>

        <div class="election-footer">
          <span class="tag tag-blue">Active</span>
          <a href="login" class="btn btn-primary" style="padding:9px 20px;font-size:13px;">
            Vote Now →
          </a>
        </div>
      </div>

    <%
        }
    } else {
    %>

      <p style="color:white;">No active elections right now</p>

    <%
    }
    %>

    </div><!-- /.elections-grid -->

  </div>
</section>

<!-- ══════════════════════════════════════════════════
     5. LIVE ELECTION HIGHLIGHT
══════════════════════════════════════════════════ -->
<section class="section live-section">
  <div class="container">
    <div class="live-inner">

      <!-- Left: Info & Stats -->
      <div>
        <span class="live-badge"><span class="live-dot"></span>LIVE NOW</span>
        <h2 class="live-title">Panchayat General Elections — Karnataka</h2>
        <p class="live-desc">Polling is currently underway across 31 districts in Karnataka. Real-time turnout data is being streamed securely to the dashboard.</p>

        <div class="live-stats">
          <div class="live-stat-card">
            <div class="live-stat-num">68.4<span style="font-size:20px;color:var(--sky);">%</span></div>
            <div class="live-stat-lbl">Current Voter Turnout</div>
          </div>
          <div class="live-stat-card">
            <div class="live-stat-num">4.2<span style="font-size:20px;color:var(--saffron);">M</span></div>
            <div class="live-stat-lbl">Votes Cast So Far</div>
          </div>
          <div class="live-stat-card">
            <div class="live-stat-num">31</div>
            <div class="live-stat-lbl">Active Districts</div>
          </div>
          <div class="live-stat-card">
            <div class="live-stat-num" style="font-size:24px;">3h 20m</div>
            <div class="live-stat-lbl">Time Remaining</div>
          </div>
        </div>

        <div style="margin-top:28px;">
          <a href="#" class="btn btn-primary">📊 Live Dashboard</a>
          <a href="#" class="btn btn-ghost-white" style="margin-left:12px;">📺 Watch Coverage</a>
        </div>
      </div>

      <!-- Right: Live Vote Count Visual -->
      <div class="live-visual">
        <div class="live-election-name">🗳 Live Vote Count — Karnataka Panchayat</div>

        <div class="candidate-row">
          <div class="cand-avatar" style="background:linear-gradient(135deg,#1A3A7A,#3B82F6);">A</div>
          <div style="flex:1">
            <div class="cand-name">Arjun Krishnamurthy</div>
            <div class="cand-party">Janata Dal (S)</div>
          </div>
          <div class="cand-bar-wrap" style="max-width:120px">
            <div class="cand-bar" style="width:62%;background:var(--blue-bright)"></div>
          </div>
          <div class="cand-pct">62%</div>
        </div>

        <div class="candidate-row">
          <div class="cand-avatar" style="background:linear-gradient(135deg,#16A96F,#22C98A);">P</div>
          <div style="flex:1">
            <div class="cand-name">Priya Nandakumar</div>
            <div class="cand-party">Indian National Congress</div>
          </div>
          <div class="cand-bar-wrap" style="max-width:120px">
            <div class="cand-bar" style="width:28%;background:var(--green)"></div>
          </div>
          <div class="cand-pct">28%</div>
        </div>

        <div class="candidate-row">
          <div class="cand-avatar" style="background:linear-gradient(135deg,#F5842A,#FFB347);">R</div>
          <div style="flex:1">
            <div class="cand-name">Rohith Sharma</div>
            <div class="cand-party">Bharatiya Janata Party</div>
          </div>
          <div class="cand-bar-wrap" style="max-width:120px">
            <div class="cand-bar" style="width:10%;background:var(--saffron)"></div>
          </div>
          <div class="cand-pct">10%</div>
        </div>

        <div style="margin-top:24px;padding-top:20px;border-top:1px solid rgba(255,255,255,0.08);display:flex;align-items:center;gap:8px;">
          <div style="width:8px;height:8px;background:var(--green);border-radius:50%;animation:pulse 1.5s infinite;"></div>
          <span style="font-size:13px;color:rgba(255,255,255,0.5);">Updating every 30 seconds · Secure transmission verified</span>
        </div>
      </div>

    </div><!-- /.live-inner -->
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     6. HOW IT WORKS
══════════════════════════════════════════════════ -->
<section class="section how" id="how">
  <div class="container">

    <div class="section-header">
      <span class="section-label">Process</span>
      <h2 class="section-title">Simple. Secure. Democratic.</h2>
      <p class="section-sub">Casting your vote online takes less than 3 minutes. Here's how the secure process works.</p>
    </div>

    <div class="steps-grid">
      <div class="step-card">
        <div class="step-num-wrap"><div class="step-num">01</div></div>
        <div class="step-icon">🪪</div>
        <div class="step-title">Verify Identity</div>
        <p class="step-desc">Link your Aadhaar number and complete one-time biometric or OTP verification to confirm your voter eligibility.</p>
      </div>
      <div class="step-card">
        <div class="step-num-wrap"><div class="step-num">02</div></div>
        <div class="step-icon">🔐</div>
        <div class="step-title">Secure Login</div>
        <p class="step-desc">Access your personal ballot via multi-factor authentication. Each session is encrypted and isolated.</p>
      </div>
      <div class="step-card">
        <div class="step-num-wrap"><div class="step-num">03</div></div>
        <div class="step-icon">✅</div>
        <div class="step-title">Cast Your Vote</div>
        <p class="step-desc">Select your candidate, review your choice, and confirm. Your ballot is encrypted instantly and logged on the blockchain.</p>
      </div>
      <div class="step-card">
        <div class="step-num-wrap"><div class="step-num">04</div></div>
        <div class="step-icon">🧾</div>
        <div class="step-title">Get Your Receipt</div>
        <p class="step-desc">Receive a cryptographic vote receipt to verify your vote was counted — without revealing whom you voted for.</p>
      </div>
    </div>

  </div>
</section>

<!-- ══════════════════════════════════════════════════
     7. SECURITY & TRUST
══════════════════════════════════════════════════ -->
<section class="section security">
  <div class="container">

    <div class="section-header">
      <span class="section-label">Security &amp; Trust</span>
      <h2 class="section-title">Built for Democracy. Secured for the Nation.</h2>
      <p class="section-sub">Every vote is protected by multiple independent layers of security technology.</p>
    </div>

    <div class="security-grid">
      <div class="security-card">
        <div class="security-icon">🔒</div>
        <div class="security-title">AES-256 Encryption</div>
        <p class="security-desc">Every ballot is encrypted with military-grade AES-256 cryptography. Data is never stored in plain text at any stage.</p>
        <div class="security-badge"><span class="tag tag-blue">FIPS 140-3 Certified</span></div>
      </div>
      <div class="security-card">
        <div class="security-icon">⛓️</div>
        <div class="security-title">Blockchain Audit Trail</div>
        <p class="security-desc">Each vote is recorded as an immutable transaction on a permissioned blockchain. Results are publicly verifiable without compromising voter anonymity.</p>
        <div class="security-badge"><span class="tag tag-green">Publicly Verifiable</span></div>
      </div>
      <div class="security-card">
        <div class="security-icon">🧬</div>
        <div class="security-title">Biometric Verification</div>
        <p class="security-desc">Fingerprint and facial recognition via Aadhaar integration ensures each vote is cast by the actual registered voter — no impersonation possible.</p>
        <div class="security-badge"><span class="tag tag-blue">Aadhaar Integrated</span></div>
      </div>
      <div class="security-card">
        <div class="security-icon">🛡️</div>
        <div class="security-title">Zero-Knowledge Proofs</div>
        <p class="security-desc">Cryptographic proofs allow verification that a ballot is valid without revealing its contents — preserving secrecy while ensuring integrity.</p>
        <div class="security-badge"><span class="tag tag-saffron">Privacy First</span></div>
      </div>
      <div class="security-card">
        <div class="security-icon">👁️</div>
        <div class="security-title">24/7 SOC Monitoring</div>
        <p class="security-desc">A dedicated Security Operations Center monitors all platform activity in real-time, with automated threat detection and instant incident response.</p>
        <div class="security-badge"><span class="tag tag-green">Always On</span></div>
      </div>
      <div class="security-card">
        <div class="security-icon">🧪</div>
        <div class="security-title">Independent Audit</div>
        <p class="security-desc">Annual third-party security audits by CERT-In empanelled firms. Penetration testing and code reviews conducted before every election cycle.</p>
        <div class="security-badge"><span class="tag tag-blue">CERT-In Audited</span></div>
      </div>
    </div>

  </div>
</section>

<!-- ══════════════════════════════════════════════════
     8. APPROVED CANDIDATES PREVIEW
══════════════════════════════════════════════════ -->
<section class="section candidates" id="candidates">
  <div class="container">

    <div style="display:flex;align-items:flex-end;justify-content:space-between;flex-wrap:wrap;gap:16px;margin-bottom:52px;">
      <div>
        <span class="section-label">Approved Candidates</span>
        <h2 class="section-title" style="margin-bottom:0;">Verified &amp; Approved</h2>
      </div>
      <a href="#" class="btn btn-outline">View All 2,340 Candidates →</a>
    </div>

    <div class="candidates-grid">
      <div class="cand-card">
        <div class="cand-card-avatar" style="background:linear-gradient(135deg,#1A3A7A,#3B82F6);">A</div>
        <div class="cand-card-name">Arjun Mehta</div>
        <div class="cand-card-party">Indian National Congress</div>
        <div class="cand-card-constituency">📍 Mumbai North</div>
        <div class="verified-badge">✓ Verified</div>
      </div>
      <div class="cand-card">
        <div class="cand-card-avatar" style="background:linear-gradient(135deg,#F5842A,#FFB347);">S</div>
        <div class="cand-card-name">Sunita Rao</div>
        <div class="cand-card-party">Bharatiya Janata Party</div>
        <div class="cand-card-constituency">📍 Bengaluru South</div>
        <div class="verified-badge">✓ Verified</div>
      </div>
      <div class="cand-card">
        <div class="cand-card-avatar" style="background:linear-gradient(135deg,#16A96F,#22C98A);">R</div>
        <div class="cand-card-name">Ravi Shankar</div>
        <div class="cand-card-party">Aam Aadmi Party</div>
        <div class="cand-card-constituency">📍 Delhi Central</div>
        <div class="verified-badge">✓ Verified</div>
      </div>
      <div class="cand-card">
        <div class="cand-card-avatar" style="background:linear-gradient(135deg,#7B2D8B,#A855F7);">P</div>
        <div class="cand-card-name">Priyanka Verma</div>
        <div class="cand-card-party">Samajwadi Party</div>
        <div class="cand-card-constituency">📍 Lucknow East</div>
        <div class="verified-badge">✓ Verified</div>
      </div>
    </div>

  </div>
</section>

<!-- ══════════════════════════════════════════════════
     9. ANNOUNCEMENTS  +  10. QUICK ACTIONS
══════════════════════════════════════════════════ -->
<section class="section announcements">
  <div class="container">
    <div class="announcements-inner">

      <!-- Notice Board -->
      <div>
        <span class="section-label">Official Notices</span>
        <h2 class="section-title">Notice Board</h2>
        <div class="notice-board" style="margin-top:28px;">
          <div class="notice-header">
            <span style="font-size:16px;">📋</span>
            <h3>Official Announcements</h3>
          </div>
          <div class="notice-item">
            <div class="notice-date">APR 02, 2025 · URGENT</div>
            <div class="notice-title">Voter ID Correction Window Open — Submit Before April 10</div>
            <div class="notice-preview">Registered voters may submit name/address corrections through their constituency officer or via the portal.</div>
          </div>
          <div class="notice-item">
            <div class="notice-date">MAR 28, 2025 · NOTICE</div>
            <div class="notice-title">Model Code of Conduct Enforced Across All States</div>
            <div class="notice-preview">The Model Code of Conduct comes into effect from March 28 for all upcoming state and central elections.</div>
          </div>
          <div class="notice-item">
            <div class="notice-date">MAR 20, 2025 · UPDATE</div>
            <div class="notice-title">Biometric Enrollment Camps — Schedule Released</div>
            <div class="notice-preview">New schedule for biometric enrollment camps in rural constituencies has been published on the portal.</div>
          </div>
          <div class="notice-item">
            <div class="notice-date">MAR 15, 2025 · INFO</div>
            <div class="notice-title">Platform v3.2 Released — Enhanced Security Features</div>
            <div class="notice-preview">VoteSecure v3.2 includes hardware key support, enhanced audit logging, and improved accessibility features.</div>
          </div>
        </div>
      </div>

      <!-- Quick Actions -->
      <div>
        <span class="section-label">Quick Actions</span>
        <h2 class="section-title">What Do You Need?</h2>
        <div class="quick-actions-panel" style="margin-top:28px;">
          <div class="qaction-card blue">
            <div class="qaction-icon">📝</div>
            <div>
              <div class="qaction-title">Register to Vote</div>
              <div class="qaction-desc">First-time voter? Register online in 5 minutes</div>
            </div>
            <div style="margin-left:auto;font-size:18px;color:var(--gray-400);">→</div>
          </div>
          <div class="qaction-card green">
            <div class="qaction-icon">🔍</div>
            <div>
              <div class="qaction-title">Find Your Polling Booth</div>
              <div class="qaction-desc">Enter your constituency to find your booth</div>
            </div>
            <div style="margin-left:auto;font-size:18px;color:var(--gray-400);">→</div>
          </div>
          <div class="qaction-card saffron">
            <div class="qaction-icon">📊</div>
            <div>
              <div class="qaction-title">Download Voter Card</div>
              <div class="qaction-desc">Digital voter card (e-EPIC) download</div>
            </div>
            <div style="margin-left:auto;font-size:18px;color:var(--gray-400);">→</div>
          </div>
          <div class="qaction-card red">
            <div class="qaction-icon">🚨</div>
            <div>
              <div class="qaction-title">Report Fraud / Malpractice</div>
              <div class="qaction-desc">File a grievance or report suspicious activity</div>
            </div>
            <div style="margin-left:auto;font-size:18px;color:var(--gray-400);">→</div>
          </div>
        </div>
      </div>

    </div><!-- /.announcements-inner -->
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     11. APPLICATION STATUS CHECKER
══════════════════════════════════════════════════ -->
<section class="section checker">
  <div class="container">
    <div class="checker-inner">

      <!-- Left: Description -->
      <div class="checker-left">
        <span class="section-label" style="color:var(--sky);">Application Tracker</span>
        <h2 class="section-title">Check Your Status Instantly</h2>
        <p class="section-sub">Whether you're a voter checking registration or a candidate tracking your nomination — get instant status updates in seconds.</p>
        <div style="display:flex;flex-direction:column;gap:16px;margin-top:32px;">
          <div style="display:flex;align-items:center;gap:12px;color:rgba(255,255,255,0.65);font-size:14px;"><span style="font-size:20px;">✔</span> Voter Registration Status</div>
          <div style="display:flex;align-items:center;gap:12px;color:rgba(255,255,255,0.65);font-size:14px;"><span style="font-size:20px;">✔</span> Candidate Nomination Status</div>
          <div style="display:flex;align-items:center;gap:12px;color:rgba(255,255,255,0.65);font-size:14px;"><span style="font-size:20px;">✔</span> Grievance / Complaint Status</div>
          <div style="display:flex;align-items:center;gap:12px;color:rgba(255,255,255,0.65);font-size:14px;"><span style="font-size:20px;">✔</span> Document Verification Progress</div>
        </div>
      </div>

      <!-- Right: Form -->
      <div class="checker-form">
        <div style="font-size:20px;font-weight:700;color:var(--white);margin-bottom:6px;">Application Status Checker</div>
        <div style="font-size:14px;color:rgba(255,255,255,0.5);margin-bottom:28px;">Enter your details to track your application</div>

        <div class="form-group">
          <label class="form-label">Application Type</label>
          <select class="form-select">
            <option>Voter Registration</option>
            <option>Candidate Nomination</option>
            <option>Grievance / Complaint</option>
            <option>Document Verification</option>
          </select>
        </div>
        <div class="form-group">
          <label class="form-label">Application / Reference ID</label>
          <input class="form-input" type="text" placeholder="e.g. APP-2025-MH-00847">
        </div>
        <div class="form-group">
          <label class="form-label">Registered Mobile Number</label>
          <input class="form-input" type="tel" placeholder="+91 98765 43210">
        </div>
        <button class="btn btn-primary" style="width:100%;justify-content:center;padding:15px;font-size:16px;">
          🔍 Track Status
        </button>
        <p style="text-align:center;font-size:12px;color:rgba(255,255,255,0.35);margin-top:16px;">
          An OTP will be sent to your registered mobile for verification
        </p>
      </div>

    </div><!-- /.checker-inner -->
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     12. PAST ELECTION RESULTS
══════════════════════════════════════════════════ -->
<section class="section results" id="results">
  <div class="container">

    <div style="display:flex;align-items:flex-end;justify-content:space-between;flex-wrap:wrap;gap:16px;margin-bottom:52px;">
      <div>
        <span class="section-label">Archive</span>
        <h2 class="section-title" style="margin-bottom:0;">Past Election Results</h2>
      </div>
      <a href="#" class="btn btn-outline">Full Results Archive →</a>
    </div>

     <%@ page import="java.util.*" %>
<%@ page import="com.univ.pojo.Candidate" %>
    <div class="results-grid">

      <%
List<Candidate> resultCandidates =
(List<Candidate>)request.getAttribute("resultCandidates");

if(resultCandidates != null && !resultCandidates.isEmpty()){

    for(Candidate c : resultCandidates){
%>

<div class="result-card">

    <div class="result-election">
        <%= c.getElectionType() %>
    </div>

    <div class="result-date">
        CONSTITUENCY: <%= c.getConstituency() %>
    </div>

    <div class="result-winner">
        <div class="winner-avatar"
             style="background:linear-gradient(135deg,#16A96F,#22C98A);">
            <%= c.getUsername().charAt(0) %>
        </div>

        <div>
            <div class="winner-label">🏆 Candidate</div>

            <div class="winner-name">
                <%= c.getUsername() %>
                (<%= c.getPartyName() %>)
            </div>
        </div>
    </div>

    <div class="result-bars">

        <div class="result-bar-row">

            <div class="result-bar-name">
                Votes
            </div>

            <div class="result-bar-wrap">

                <div class="result-bar-fill"
     style="width: <%= c.getVoteCount() %>%; background:var(--blue-bright);">
</div>

</div>

<div class="result-bar-pct">
    <%= c.getVoteCount() %>
</div>

        </div>

    </div>

</div>

<%
    }
}
%>
      
    </div><!-- /.results-grid -->
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     13. FEEDBACK + GRIEVANCE / FRAUD REPORT
══════════════════════════════════════════════════ -->
<section class="section forms-section">
  <div class="container">

    <div class="section-header" style="margin-bottom:52px;">
      <span class="section-label">Feedback &amp; Grievances</span>
      <h2 class="section-title">Your Voice Matters</h2>
      <p class="section-sub">Share your experience or report concerns. Every submission is reviewed by the ECI compliance team within 48 hours.</p>
    </div>

    <div class="forms-inner">

      <!-- Feedback Form -->
      <div class="form-card">
        <div class="form-card-title">💬 Platform Feedback</div>
        <div class="form-card-desc">Help us improve the voting experience. Share your feedback, suggestions, or report any technical issues.</div>
        <div style="display:flex;flex-direction:column;gap:14px;">
          <input class="light-form-input" type="text" placeholder="Your Full Name">
          <input class="light-form-input" type="email" placeholder="Email Address">
          <select class="light-form-select">
            <option>Select Category</option>
            <option>Technical Issue</option>
            <option>UI/UX Suggestion</option>
            <option>Accessibility</option>
            <option>General Feedback</option>
          </select>
          <textarea class="light-form-textarea" placeholder="Describe your feedback or issue in detail..."></textarea>
          <div style="display:flex;align-items:center;gap:10px;font-size:13px;color:var(--gray-600);">
            <input type="checkbox" id="anon"> <label for="anon">Submit anonymously</label>
          </div>
          <button class="btn btn-primary" style="justify-content:center;padding:14px;">Submit Feedback</button>
        </div>
      </div>

      <!-- Fraud / Grievance Report -->
      <div class="form-card" style="border-left:4px solid var(--red);">
        <div class="form-card-title">🚨 Fraud / Grievance Report</div>
        <div class="form-card-desc">Report electoral malpractice, booth capturing, voter intimidation, or any fraudulent activity. Submissions are confidential.</div>
        <div style="display:flex;flex-direction:column;gap:14px;">
          <input class="light-form-input" type="text" placeholder="Your Full Name (Optional)">
          <input class="light-form-input" type="text" placeholder="Constituency / Location of Incident">
          <select class="light-form-select">
            <option>Type of Incident</option>
            <option>Voter Intimidation</option>
            <option>Booth Capturing</option>
            <option>Vote Buying / Bribery</option>
            <option>Identity Fraud</option>
            <option>Fake Voting</option>
            <option>Other</option>
          </select>
          <input class="light-form-input" type="datetime-local">
          <textarea class="light-form-textarea" placeholder="Describe the incident in detail. Include names, locations, or any evidence..."></textarea>
          <button class="btn btn-saffron" style="justify-content:center;padding:14px;background:linear-gradient(135deg,var(--red),#FC8181);box-shadow:0 4px 20px rgba(229,62,62,0.35);">
            🚨 Submit Report
          </button>
          <p style="font-size:12px;color:var(--gray-400);text-align:center;">Reports are encrypted and forwarded directly to ECI compliance officers</p>
        </div>
      </div>

    </div><!-- /.forms-inner -->
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     14. FAQ ACCORDION
══════════════════════════════════════════════════ -->
<section class="section faq">
  <div class="container">

    <div class="section-header">
      <span class="section-label">FAQ</span>
      <h2 class="section-title">Frequently Asked Questions</h2>
      <p class="section-sub">Everything you need to know about online voting on VoteSecure.</p>
    </div>

    <div class="faq-list">

      <div class="faq-item open">
        <div class="faq-q" onclick="toggleFaq(this)">
          Is my vote truly anonymous and secret?
          <span class="faq-chevron">▾</span>
        </div>
        <div class="faq-a">
          Yes, absolutely. VoteSecure uses zero-knowledge cryptographic proofs to separate your identity from your ballot. Once you cast your vote, it is cryptographically anonymized. Even platform administrators cannot link a specific ballot to a specific voter. Your choice is entirely private.
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-q" onclick="toggleFaq(this)">
          What if I don't have an Aadhaar card? Can I still vote?
          <span class="faq-chevron">▾</span>
        </div>
        <div class="faq-a">
          Yes. While Aadhaar is the primary method for biometric verification, you can also verify your identity using your EPIC (Voter ID Card) number combined with a registered mobile OTP. Please visit your local election office to link alternative documents to your voter profile.
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-q" onclick="toggleFaq(this)">
          What happens if the internet goes down while I'm voting?
          <span class="faq-chevron">▾</span>
        </div>
        <div class="faq-a">
          The platform uses session persistence and ballot buffering technology. If your connection drops mid-session, your progress is securely saved for up to 10 minutes. You can reconnect and complete your vote. If a vote was not confirmed, the system will not count it — you can try again within the voting window.
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-q" onclick="toggleFaq(this)">
          Can I change my vote after submitting?
          <span class="faq-chevron">▾</span>
        </div>
        <div class="faq-a">
          No. Once you confirm your ballot, it is final. The system displays a clear confirmation screen before submission, and you will have 30 seconds to review your choice before it is recorded. This is in line with standard electoral procedures to maintain the integrity of the election.
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-q" onclick="toggleFaq(this)">
          How do I know my vote was actually counted?
          <span class="faq-chevron">▾</span>
        </div>
        <div class="faq-a">
          After voting, you receive a cryptographic receipt with a unique hash code. You can enter this code on the public verification portal after the election to confirm your vote was included in the final tally — without revealing your candidate choice. This is powered by the same blockchain audit trail that all results use.
        </div>
      </div>

      <div class="faq-item">
        <div class="faq-q" onclick="toggleFaq(this)">
          How can candidates apply for nominations through the platform?
          <span class="faq-chevron">▾</span>
        </div>
        <div class="faq-a">
          Candidates can register through the Candidate Portal using their PAN, Aadhaar, and party affiliation documents. The nomination form (Form 2-B) can be filled online, and all supporting documents can be uploaded digitally. The Election Commission reviews applications within 5 working days.
        </div>
      </div>

    </div><!-- /.faq-list -->
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     15. CONTACT / SUPPORT
══════════════════════════════════════════════════ -->
<section class="section contact" id="contact">
  <div class="container">
    <div class="contact-inner">

      <!-- Info -->
      <div>
        <span class="section-label">Support</span>
        <h2 class="section-title">We're Here to Help</h2>
        <p class="section-sub">Contact our support team for technical assistance, accessibility accommodations, or general queries about the election process.</p>

        <div class="contact-info">
          <div class="contact-item">
            <div class="contact-icon">📞</div>
            <div>
              <div class="contact-item-title">Voter Helpline</div>
              <div class="contact-item-val">1950 (Toll-Free, 24/7)</div>
            </div>
          </div>
          <div class="contact-item">
            <div class="contact-icon">📧</div>
            <div>
              <div class="contact-item-title">Email Support</div>
              <div class="contact-item-val">support@votesecure.gov.in</div>
            </div>
          </div>
          <div class="contact-item">
            <div class="contact-icon">💬</div>
            <div>
              <div class="contact-item-title">Live Chat</div>
              <div class="contact-item-val">Available Mon–Sat, 8 AM – 10 PM IST</div>
            </div>
          </div>
          <div class="contact-item">
            <div class="contact-icon">🏢</div>
            <div>
              <div class="contact-item-title">Election Commission of India</div>
              <div class="contact-item-val">Nirvachan Sadan, Ashoka Road, New Delhi – 110001</div>
            </div>
          </div>
        </div>
      </div>

      <!-- Contact Form -->
      <div>
        <div style="background:var(--off-white);border-radius:var(--radius-lg);padding:40px;border:1px solid var(--gray-100);">
          <div style="font-size:20px;font-weight:700;color:var(--navy);margin-bottom:6px;">Send Us a Message</div>
          <div style="font-size:14px;color:var(--gray-600);margin-bottom:28px;">We typically respond within 4–6 business hours</div>
          <div class="contact-form">
            <input class="light-form-input" type="text" placeholder="Full Name">
            <input class="light-form-input" type="email" placeholder="Email Address">
            <input class="light-form-input" type="text" placeholder="Voter ID / Reference Number (Optional)">
            <select class="light-form-select">
              <option>Select Topic</option>
              <option>Technical Support</option>
              <option>Registration Help</option>
              <option>Candidate Query</option>
              <option>Accessibility</option>
              <option>Other</option>
            </select>
            <textarea class="light-form-textarea" placeholder="Describe your issue or question..."></textarea>
            <button class="btn btn-primary" style="justify-content:center;padding:14px;">Send Message →</button>
          </div>
        </div>
      </div>

    </div><!-- /.contact-inner -->
  </div>
</section>

<!-- ══════════════════════════════════════════════════
     16. FOOTER
══════════════════════════════════════════════════ -->
<footer class="footer">
  <div class="footer-top">
    <div class="footer-inner">

      <!-- Brand -->
      <div>
        <a href="#" class="nav-logo" style="margin-bottom:16px;display:inline-flex;">
          <div class="nav-logo-icon">🗳️</div>
          <div class="nav-logo-text">
            <div class="brand" style="font-size:18px;">VoteSecure</div>
            <div class="tagline">National E-Voting Portal</div>
          </div>
        </a>
        <p class="footer-brand-desc">India's Official Digital Election Platform, authorized and operated under the Election Commission of India. Securing democracy through technology, transparency, and trust.</p>
        <div class="footer-socials">
          <div class="social-btn">𝕏</div>
          <div class="social-btn">f</div>
          <div class="social-btn">in</div>
          <div class="social-btn">▶</div>
        </div>
      </div>

      <!-- Voters -->
      <div>
        <div class="footer-col-title">Voters</div>
        <ul class="footer-links">
          <li><a href="#">Register to Vote</a></li>
          <li><a href="#">Find Polling Booth</a></li>
          <li><a href="#">Check Status</a></li>
          <li><a href="#">Download e-EPIC</a></li>
          <li><a href="#">Candidate List</a></li>
          <li><a href="#">Election Schedule</a></li>
        </ul>
      </div>

      <!-- Candidates -->
      <div>
        <div class="footer-col-title">Candidates</div>
        <ul class="footer-links">
          <li><a href="#">File Nomination</a></li>
          <li><a href="#">Upload Documents</a></li>
          <li><a href="#">Approval Status</a></li>
          <li><a href="#">Campaign Guidelines</a></li>
          <li><a href="#">Finance Declaration</a></li>
          <li><a href="#">Candidate Handbook</a></li>
        </ul>
      </div>

      <!-- Legal -->
      <div>
        <div class="footer-col-title">Legal &amp; Info</div>
        <ul class="footer-links">
          <li><a href="#">Privacy Policy</a></li>
          <li><a href="#">Terms of Use</a></li>
          <li><a href="#">Accessibility</a></li>
          <li><a href="#">RTI Information</a></li>
          <li><a href="#">Security Audit Reports</a></li>
          <li><a href="#">Open Source Code</a></li>
        </ul>
      </div>

    </div><!-- /.footer-inner -->
  </div>

  <div class="footer-bottom">
    <div class="footer-bottom-inner">
      <div class="footer-bottom-left">
        © 2025 Election Commission of India · VoteSecure · All Rights Reserved · NIC India
      </div>
      <div class="footer-cert">
        <div class="cert-badge">🔒 ISO 27001</div>
        <div class="cert-badge">✅ CERT-In</div>
        <div class="cert-badge">🇮🇳 MeitY Approved</div>
        <div class="cert-badge">⛓️ Blockchain Secured</div>
      </div>
    </div>
  </div>
</footer>

<!-- JavaScript (deferred, loads after DOM is ready) -->
<script src="js/evoting-scripts.js" defer></script>

</body>
</html>
