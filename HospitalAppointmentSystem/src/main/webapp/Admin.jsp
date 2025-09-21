<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
    }

    .navbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      background-color: white;
      padding: 20px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }

    .nav-left {
      display: flex;
      align-items: center;
      gap: 20px;
    }

    .nav-left a {
      text-decoration: none;
      color: black;
      font-weight: bold;
    }

    .logout-btn {
      background-color: #0d2d4f;
      color: white;
      padding: 8px 16px;
      text-decoration: none;
      border-radius: 5px;
      font-weight: bold;
      transition: background-color 0.3s ease;
    }

    .logout-btn:hover {
      background-color: #0056b3;
    }
  </style>
</head>
<body>

  <div class="navbar">
    <div class="nav-left">
      <span style="font-size: 24px; color: #0d2d4f;"><strong>+ DocCure</strong></span>
      
      <a href="viewRecords">View All Appointments</a>
      
    </div>
    <a href="AdminLogin.jsp" class="logout-btn">Log out</a>
  </div>






</body>
</html>