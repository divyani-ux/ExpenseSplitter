<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>HomePage</title>
<link rel="stylesheet" href="css/home.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>


   <div class="navbar">
       <div class="left">
           <h2>ExpenseSplitter</h2>
       </div>
       <div class="right">
           <a href="/"><i class="fa-regular fa-bell"></i></a>
           <a href="/"><i class="fa-solid fa-gear"></i></a>
           <a href="/"><i class="fa-regular fa-comment-dots"></i></a>
           <a href="/"><i class="fa-regular fa-user"></i></a>

       </div>
   </div>
   <div class="sidebar">
       <div class="menu">
           <button onclick="showPage('dashboard', this)">
               <i class="fa-solid fa-gauge"></i> Home
           </button>

           <button onclick="showPage('individual', this)">
               <i class="fa-solid fa-book"></i> Individual Tracker
           </button>

           <button onclick="showPage('group', this)">
               <i class="fa-solid fa-briefcase"></i> Group Splitter
           </button>
       </div>
   </div>

    <%
    String name = (String) session.getAttribute("name");

    if (name == null) {
        response.sendRedirect("login.jsp");
    }
    %>
   <div class="hii">
       <h2>Welcome,  <%= name %></h2>
   </div>
   <div class="main">
   <div class="container">
       <div class="card">
           <i class="fa-solid fa-wallet"></i>
           <h3>Individual Tracker</h3>
           <p>Manage your day-to-day expenses efficiently <br>
               by recording transactions,organizing them into categories</p>
       </div>
       <div class="card">
           <i class="fa-solid fa-user-group icon"></i>
           <h3>Group Splitter</h3>
           <p>Split expenses effortlessly with friends <br>
               or groups. Record shared costs, track who paid,<br>
               and automatically calculate how much each member owes.</p>
       </div>
   </div>
   </div>




</body>
</html>