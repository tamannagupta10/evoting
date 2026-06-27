<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login - VoteSecure</title>

<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@700;800&family=DM+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/evoting-styles.css">

<style>
.register-hero { 
  background: linear-gradient(135deg, var(--navy) 0%, var(--navy-mid) 100%); 
  min-height: 100vh; 
  display: flex; 
  align-items: flex-start;   /* FIX */
  padding-top: 60px;         /* FIX */
}

.register-hero * { color: white !important; }

.register-hero input, .register-hero select { 
  background: rgba(255,255,255,0.1) !important; 
  border: 1px solid rgba(255,255,255,0.3) !important; 
  color: white !important; 
}

.register-hero input::placeholder { 
  color: rgba(255,255,255,0.6) !important; 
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
Secure<br>
<span style="color: var(--saffron);">Portal Login</span>
</h1>

<p style="font-size:18px; color:rgba(255,255,255,0.8); margin-bottom:30px;">
Access Voter, Candidate, or Admin dashboard securely.
</p>

<a href="reg" class="btn btn-ghost-white">New User? Register Now</a>
</div>

<!-- RIGHT -->
<div style="background: rgba(255,255,255,0.05); border-radius: 20px; padding: 40px;">

<h2 style="margin-bottom:20px;">Login Form</h2>

<form action="checkUser" method="post">

<!-- ROLE -->
<div class="form-group">
<label class="form-label">Select Role</label>
<select class="form-select" name="role" id="roleSelect" required>
<option value="VOTER">VOTER</option>
<option value="CANDIDATE">CANDIDATE</option>
<option value="ADMIN">ADMIN</option>
</select>
</div>

<!-- VOTER ID -->
<div class="form-group">
<label class="form-label">Username</label>
<input class="form-input" 
       type="text" 
       name="username" 
       id="userId"
       placeholder="Enter Username"
       required>
</div>

<!-- PASSWORD -->
<div class="form-group">
<label class="form-label">Password / OTP</label>
<input class="form-input" 
       type="password" 
       name="password" 
       placeholder="Enter password or OTP"
       required>
</div>

<button type="submit" class="btn btn-primary" style="width:100%;">
Login Securely
</button>

<p style="text-align:center; font-size:12px; margin-top:10px;">
OTP will be sent to registered mobile/email
</p>

</form>

</div>
</div>
</div>
</section>

<script>
const role = document.getElementById("roleSelect");
const input = document.getElementById("userId");

role.addEventListener("change", function(){
  if(this.value === "ADMIN"){
    input.placeholder = "Enter Admin ID";
  } else if(this.value === "CANDIDATE"){
    input.placeholder = "Enter Candidate ID / Aadhaar";
  } else {
    input.placeholder = "Enter Voter ID / Aadhaar";
  }
});
</script>

</body>
</html>