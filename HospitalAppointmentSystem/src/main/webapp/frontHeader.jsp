<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
 * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', sans-serif;
      background: #fff;
    }

    header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 20px 40px;
      background-color: white;
      border-bottom: 1px solid #eee;
    }

    .logo {
      font-size: 24px;
      font-weight: bold;
      color: #0d2d4f;
      display: flex;
      align-items: center;
    }

    .logo::before {
       content: '+';
      font-size: 28px;
      margin-right: 5px;
      color: #0d2d4f;
    }

    nav {
      display: flex;
      align-items: center;
      gap: 25px;
    }

    nav a {
      text-decoration: none;
      color: #000;
      font-weight: 500;
      transition: color 0.3s;
    }

    nav a:hover {
      color: #0c82f3;
    }

    .dropdown {
      position: relative;
      display: inline-block;
    }

    .dropdown-content {
      display: none;
      position: absolute;
      right: 0;
      background-color: #fff;
      min-width: 160px;
      box-shadow: 0px 8px 16px rgba(0,0,0,0.1);
      z-index: 1;
      border-radius: 5px;
      overflow: hidden;
    }

    .dropdown-content a {
      color: #333;
      padding: 12px 16px;
      text-decoration: none;
      display: block;
    }

    .dropdown-content a:hover {
      background-color: #f1f1f1;
    }

    .dropdown:hover .dropdown-content {
      display: block;
    }

    .contact {
      text-align: right;
    }
    
</style>
<body>
 <header>
  
    <div class="logo" >DocCure</div>
    <nav>
      <a href="Home.jsp">Home</a>
      <a href="Doctors.jsp">Doctors</a>
      <a href="aboutUs.jsp">About us</a>
    </nav>
    <div class="contact">
      <strong>Contact</strong>
      <span>+91 8042756985</span>
    </div>
    <div class="dropdown">
      <a href="#">Admin Login</a>
      <div class="dropdown-content">
        <a href="AdminLogin.jsp">Admin Login</a>
  <%--      <a href="DoctorLogin.jsp">Doctor Login</a>
        <a href="patientLogin.jsp">Patient Login</a>
        <a href="patientSignup.jsp">Patient Signup</a>
        
--%> 
      </div>
    </div>
  </header>
</body>
</html>