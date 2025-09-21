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
      font-family: 'Segoe UI', sans-serif;
      background-color: #f9f9f9;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      margin: 0;
    }

    .success {
      text-align: center;
      background-color: #ffffff;
      padding: 40px 30px;
      border-radius: 10px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
    }

    .success-message {
      font-size: 20px;
      color: #0d2d4f;
      margin-bottom: 20px;
    }

    .back-link {
      display: inline-block;
      font-size: 16px;
      color: #007BFF;
      text-decoration: none;
      border: 1px solid #007BFF;
      padding: 8px 16px;
      border-radius: 5px;
      transition: background-color 0.3s ease, color 0.3s ease;
    }

    .back-link:hover {
      background-color: #007BFF;
      color: #ffffff;
    }
  </style>
</head>
<body>
  <div class="success">
    <div id="successMessage" class="success-message">
      ✅ Your appointment has been booked successfully!
    </div>
  <!--   
   <form action="Update" method="post">
   <input type="hidden" name="id" value="${sessionScope.patientId}" />

    <!-- Or if you store it in session -->
    <!-- <input type="hidden" name="id" value="${sessionScope.patient.id}" /> -->
<!-- 
    <button type="submit">Edit Appointment details</button>
</form>

			--> 		<br><br>
    
    <a href="Home.jsp" class="back-link">← Back to Home</a>
  </div>
</body>
</html>