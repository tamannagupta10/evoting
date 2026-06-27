<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Voter Registration - VoteSecure</title>

<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;800&family=DM+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/evoting-styles.css">

<style>
.register-hero {
  background: linear-gradient(135deg, var(--navy) 0%, var(--navy-mid) 100%);
  min-height: 100vh;
  display: flex;
  align-items: flex-start;
  padding-top: 40px;
}
.register-hero * { color: white; }

.register-hero input, .register-hero select {
  background: rgba(255,255,255,0.1);
  border: 1px solid rgba(255,255,255,0.3);
  color: white;
}
</style>
</head>

<body>

<nav class="navbar"></nav>

<section class="register-hero">
<div class="container">

<div style="display: grid; grid-template-columns: 1fr 1fr; gap: 80px; align-items: start;">
<!-- LEFT -->
<div>
<h1 class="hero-title" style="font-size:48px;">
Complete Your<br>
<span style="color: var(--saffron);">Voter Registration</span>
</h1>

<p style="font-size:18px; color:rgba(255,255,255,0.8); margin-bottom:30px;">
Register securely and participate in digital elections 
</p>

<a href="login" class="btn btn-ghost-white">Already Registered? Login</a>
</div>

<!-- RIGHT FORM -->
<div style="background: rgba(255,255,255,0.05); padding:40px; border-radius:20px;">

<h2 style="margin-bottom:20px;">Registration Form</h2>

<form action="doRegister" method="post" enctype="multipart/form-data">

<!-- NAME -->
<div class="form-group">
<label class="form-label">Username</label>
<input class="form-input" type="text" name="username" required>
</div>

<!-- AADHAAR -->
<div class="form-group">
<label class="form-label">Aadhaar Number</label>
<input class="form-input" type="text" name="aadhaar" maxlength="12" required>
</div>

<!-- EMAIL -->
<div class="form-group">
<label class="form-label">Email</label>
<input class="form-input" type="email" name="email" required>
</div>

<!-- PHONE -->
<div class="form-group">
<label class="form-label">Phone</label>
<input class="form-input" type="text" name="phoneno" maxlength="10" required>
</div>

<!-- DOB -->
<div class="form-group">
<label class="form-label">Date of Birth</label>
<input class="form-input" type="date" name="dob" required>
</div>

<!-- ADDRESS -->
<div class="form-group">
<label class="form-label">Address</label>
<input class="form-input" type="text" name="address" required>
</div>

<!-- STATE -->
<div class="form-group">
<label class="form-label">State</label>
<select class="form-select" name="state" required>
<option value="">Select State</option>
<option>Madhya Pradesh</option>
<option>Uttar Pradesh</option>
<option>Maharashtra</option>
<option>Delhi</option>
</select>
</div>

<!-- CONSTITUENCY -->
<div class="form-group">
<label class="form-label">Constituency</label>
<select class="form-select" name="constituency" required>
<option value="">Select</option>
<option value="Indore">Indore</option>
    <option value="Bhopal">Bhopal</option>
    <option value="Dhar">Dhar</option>
    <option value="Ujjain">Ujjain</option>
    <option value="Jabalpur">Jabalpur</option>
</select>
</div>

<!-- ROLE -->
<div class="form-group">
<label class="form-label">Register As</label>
<select class="form-select" name="role" id="roleSelect" required>
<option value="VOTER">VOTER</option>
<option value="CANDIDATE">CANDIDATE</option>
</select>
</div>

<!-- CANDIDATE EXTRA FIELDS -->
<div id="candidateFields" style="display:none;">

<div class="form-group">
<label class="form-label">Party Name</label>
<input class="form-input" type="text" name="partyName">
</div>
<div class="form-group">
<label class="form-label">Election Type</label>

<select class="form-select" name="electionType">
    <option value="">Select Election</option>
    <option value="Lok Sabha">Lok Sabha</option>
    <option value="Vidhan Sabha">Vidhan Sabha</option>
    <option value="Municipal Election">Municipal Election</option>
    <option value="Panchayat Election">Panchayat Election</option>
</select>
</div>
<div class="form-group">
<label class="form-label">Manifesto</label>
<input class="form-input" type="text" name="manifesto">
</div>

<div class="form-group">
<label class="form-label">Party Symbol</label>
<input class="form-input" type="file" name="partySymbol">
</div>

</div>

<!-- PROFILE PIC -->
<div class="form-group">
<label class="form-label">Profile Picture</label>
<input class="form-input" type="file" name="dp">
</div>

<!-- PASSWORD 
<div class="form-group">
<label class="form-label">Password</label>
<input class="form-input" type="password" name="password" required>
</div>-->

<!-- HIDDEN -->
<input type="hidden" name="hasVoted" value="false">
<input type="hidden" name="isApproved" value="false">

<!-- BUTTON -->
<button type="submit" class="btn btn-primary" style="width:100%;">
Send for Approval
</button>

<p style="text-align:center; font-size:12px; margin-top:10px;">
Password will be sent to email
</p>

</form>

</div>
</div>
</div>
</section>

<script>
const roleSelect = document.getElementById("roleSelect");
const candidateFields = document.getElementById("candidateFields");

roleSelect.addEventListener("change", function() {
  if (this.value === "CANDIDATE") {
    candidateFields.style.display = "block";
  } else {
    candidateFields.style.display = "none";
  }
});
</script>

</body>
</html>