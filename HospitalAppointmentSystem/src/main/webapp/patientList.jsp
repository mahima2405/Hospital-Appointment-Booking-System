<%@page import="com.dto.Hospital"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Appointment List</title>
</head>
<style>
    body {
      margin: 0;
      font-family: 'Segoe UI', sans-serif;
      background-color: #f9f9f9;
    }

    .navbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      background-color: #ffffff;
      padding: 20px 40px;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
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
      transition: color 0.3s;
    }

    .nav-left a:hover {
      color: #0d2d4f;
    }

    .logout-btn {
      background-color: #0d2d4f;
      color: white;
      padding: 10px 20px;
      text-decoration: none;
      border-radius: 5px;
      font-weight: bold;
      transition: background-color 0.3s ease;
    }

    .logout-btn:hover {
      background-color: white;
      color: #0d2d4f;
    }

    table {
      width: 95%;
      margin: 30px auto;
      border-collapse: collapse;
      background-color: white;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }

    th, td {
      border: 1px solid #ddd;
      padding: 12px 10px;
      text-align: center;
      font-size: 14px;
    }

    th {
      background-color: #0d2d4f;
      color: white;
    }

    tr:nth-child(even) {
      background-color: #f2f2f2;
    }

    .action a {
      margin: 0 5px;
      padding: 6px 12px;
      border-radius: 4px;
      text-decoration: none;
      font-weight: 500;
    }

    .action .update {
      background-color: #0d2d4f;
      color: white;
    }

    .action .delete {
      background-color: #0d2d4f;
      color: white;
    }

    .action .update:hover {
      background-color: #0d2d4f;
    }

    .action .delete:hover {
      background-color: #0d2d4f;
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




      <table border="2">
        <tr>
            <th> ID</th>
            <th> Full name</th>
            <th> Gender</th>
            <th> Age</th>
            <th> Email</th>
            <th> Phone</th>
            <th> Address</th>
            <th> Purpose</th>
            <th> Doctor</th>
            <th> Appointment_date</th>
            <th> Time_slot</th>
            <th> Additional</th>
            <th> Action </th>
        </tr>


<% 
int id=1;
ArrayList<Hospital> list = new ArrayList<Hospital>();
		list = (ArrayList<Hospital>) request.getAttribute("plist");
if(list != null){
	
	for(Hospital h: list){ %>
		<tr>
		<td> <%= id++%></td>
		<td> <%=h.getFull_name() %></td>
		<td> <%=h.getGender() %></td>
		<td> <%=h.getAge() %></td>
		<td> <%=h.getEmail() %></td>
		<td> <%=h.getPhone() %></td>
		<td> <%=h.getAddress() %></td>
		<td> <%=h.getPurpose() %></td>
		<td> <%=h.getDoctor() %></td>
		<td> <%=h.getDate() %></td>
		<td> <%=h.getTime() %></td>
		<td> <%=h.getNote() %></td>
		<td> <a href="Update?id=<%=h.getId() %>"> update</a> | <a href="deleteRecords?id=<%=h.getId() %>">Delete</a></td>
	
		
		</tr>
<%	}
}
%>
      </table>
</body>
</html>