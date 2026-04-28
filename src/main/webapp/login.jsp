<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
String error = request.getParameter("error");
String success = request.getParameter("success");
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>
<link rel="stylesheet" href="css/login.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>
   <div class="main">
      <div class="container">
           <div class="leftSection">
             <h1>Welcome To ExpenseSplitter!</h1>
           </div>

           <div class="rightSection">
              <form action="Login" method="post" id="loginForm" >
                <h2>Login</h2>

                <div class="input-box">
                     <input type="text" name="username" placeholder="username" required/>
                     <i class="fa-solid fa-user"></i>
                </div>
                <div class="input-box">
                     <input type="password" name="password" placeholder="Password" required/>
                     <i class="fa-solid fa-lock"></i>
                </div>
                <a href="#">Forgot Password?</a>
                <button class="Btn">Login</button>
                  <div class="switch">
                      Don't have an account?
                      <span onclick="showSignup()">Sign up</span>
                  </div>
              </form>

               <form action="Signup" method="post" id="signupForm" class="hidden">
                   <h2>SignUp</h2>
                   <div class="input-box">
                           <input type="text" name="name" placeholder="Full Name" required>
                       </div>

                       <div class="input-box">
                           <input type="text" name="username" placeholder="Email" required>
                       </div>

                       <div class="input-box">
                           <input type="password" name="password" placeholder="Password" required>
                       </div>
                   <button class="Btn">Sign Up</button>

                   <div class="switch">
                       Already have an account?
                       <span onclick="showLogin()">Login</span>
                   </div>
               </form>

         </div>
      </div>
   </div>

<script>

    let error = "<%= error %>";
    let success = "<%= success %>";

    const loginForm = document.getElementById("loginForm");
    const signupForm = document.getElementById("signupForm");

    //  AUTO SWITCH FORM
    if (error === "exists" || error === "weak") {
        loginForm.classList.add("hidden");
        signupForm.classList.remove("hidden");
    } else {
        signupForm.classList.add("hidden");
        loginForm.classList.remove("hidden");
    }

    // POPUP ALERTS
    if (error === "exists") {
        alert("Email already exists!");
    }

    if (error === "weak") {
        alert("Password must be at least 6 characters!");
    }

    if (error === "invalid") {
        alert("Invalid username or password!");
    }

    if (success === "1") {
        alert("Signup successful! Please login.");
    }

    // TOGGLER
    function showSignup() {
        loginForm.classList.add("hidden");
        signupForm.classList.remove("hidden");
    }

    function showLogin() {
        signupForm.classList.add("hidden");
        loginForm.classList.remove("hidden");
    }

</script>
</body>
</html>