+<%@page import="com.dto.Hospital"%>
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
      background-color: #f5f7fa;
      margin: 0;
      padding: 0;
    }

    .container {
      max-width: 700px;
      margin: 50px auto;
      background: #fff;
      padding: 40px;
      border-radius: 12px;
      box-shadow: 0 10px 25px rgba(0, 0, 0, 0.08);
    }

    h2 {
      text-align: center;
      color: #5c2d91;
      margin-bottom: 30px;
    }

    label {
      display: block;
      margin: 15px 0 5px;
      font-weight: 500;
      color: #333;
    }

    input, select, textarea {
      width: 100%;
      padding: 12px;
      margin-bottom: 20px;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 15px;
      background-color: #fafafa;
    }

    textarea {
      resize: vertical;
    }

    .btn-submit {
      background-color: #6C4AB6;
      color: white;
      border: none;
      padding: 14px;
      font-size: 16px;
      border-radius: 8px;
      cursor: pointer;
      width: 100%;
      transition: background-color 0.3s ease;
    }

    .btn-submit:hover {
      background-color: #57369b;
    }

    .success-message {
      text-align: center;
      color: green;
      font-size: 16px;
      margin-top: 20px;
    }

    @media (max-width: 600px) {
      .container {
        margin: 20px;
        padding: 20px;
      }
    }
  </style>


<%@include file="frontHeader.jsp" %>
<body>

<% 
Hospital h =(Hospital) request.getAttribute("patient");
%>
<div class="container">

<%
String u= (String) session.getAttribute("msg");
%>

<h2 class="jumbotron">Edit Patient Record</h2>
		<form action="Update" method="post">
			<div class="form-group">
				<label for="exampleInputEmail1">ID</label> <input type="number"
					class="form-control" id="exampleInputEmail1"
					aria-describedby="emailHelp" name="id" value="<%=h.getId()%>"
					readonly="readonly">
			</div>
			<div class="form-group">
				<label for="exampleInputEmail1">NAME</label> <input type="text"
					class="form-control" id="exampleInputEmail1"
					aria-describedby="emailHelp" name="fullName" value="<%=h.getFull_name()%>">
			</div>
			
	<div class="form-group">
      <label for="gender">Gender</label>
      <select id="gender" name="gender" required>
        <option value="">-- Select Gender --</option>
        <option value="Male">Male</option>
        <option value="Female">Female</option>
        <option value="Other">Other</option>
      </select>
      </div>
      
      <div class="form-group">
				<label for="exampleInputEmail1">Age</label> <input type="text"
					class="form-control" id="exampleInputEmail1"
					aria-describedby="emailHelp" name="age" value="<%=h.getAge()%>">
			</div>

        <div class="form-group">
				<label for="exampleInputEmail1">Email</label> <input type="text"
					class="form-control" id="exampleInputEmail1"
					aria-describedby="emailHelp" name="email" value="<%=h.getEmail()%>">
			</div>
       <div class="form-group">
				<label for="exampleInputEmail1">Phone number</label> <input type="text"
					class="form-control" id="exampleInputEmail1"
					aria-describedby="emailHelp" name="phone" value="<%=h.getPhone()%>">
			</div>
			
			<div class="form-group">
				<label for="exampleInputEmail1">Address</label> <input type="text"
					class="form-control" id="exampleInputEmail1"
					aria-describedby="emailHelp" name="address" value="<%=h.getAddress()%>">
			</div>


      
      

      <div class="form-group">
      <label for="purpose">Choose a Purpose</label>
      <select id="purpose" name="purpose" required>
        <option value="">-- Select Purpose --</option>
        <option value="General Physician">General Physician</option>
        <option value="Cardiologist">Cardiologist</option>
        <option value="Dentist">Dentist</option>
        <option value="Neurologist">Neurologist</option>
        <option value="Orthopedics">Orthopedics</option>
        <option value="ENT">ENT</option>
      </select>
      </div>

      <label for="doctor">Choose a Doctor</label>
      <select id="doctor" name="doctor" required value="<%= h.getDoctor() %>">
        <option value="">-- Select Doctor --</option>
      </select>

      <label for="date">Appointment Date</label>
      <input type="date" id="date" name="date" required />

      <label for="timeSlot">Choose a Time Slot</label>
      <select id="timeSlot" name="timeSlot" required>
        <option value="">-- Select Time Slot --</option>
      </select>

      <label for="notes">Additional Notes (optional)</label>
      <textarea id="notes" name="notes" rows="4"></textarea>

      <button type="submit" class="btn btn-primary">UPDATE</button>
    </form>

    
  </div>

  <script>
    const purposeSelect = document.getElementById('purpose');
    const doctorSelect = document.getElementById('doctor');
    const timeSlotSelect = document.getElementById('timeSlot');
    const form = document.getElementById('appointmentForm');
    const successMessage = document.getElementById('successMessage');

    const doctorsByPurpose = {
      'General Physician': [
        'Dr. Alice Chen',
        'Dr. Brian Singh',
        'Dr. Priya Kumar',
        'Dr. Michael Lee'
      ],
      'Cardiologist': ['Dr. John Smith'],
      'Dentist': ['Dr. Neha Patel'],
      'Neurologist': ['k'],
      'Orthopedics': ['Dr. Raj Kapoor'],
      'ENT': ['Dr. Rina Mehta'],
    'Gynecologist':['Dr.Shailey Mishra']
    };

    const timeSlots = [
      '09:00 AM - 09:30 AM',
      '10:00 AM - 10:30 AM',
      '11:00 AM - 11:30 AM',
      '02:00 PM - 02:30 PM',
      '03:00 PM - 03:30 PM',
      '04:00 PM - 04:30 PM'
    ];

    // Populate doctors based on purpose
    purposeSelect.addEventListener('change', () => {
      const selectedPurpose = purposeSelect.value;
      doctorSelect.innerHTML = '<option value="">-- Select Doctor --</option>';

      if (doctorsByPurpose[selectedPurpose]) {
        doctorsByPurpose[selectedPurpose].forEach(doctor => {
          const option = document.createElement('option');
          option.value = doctor;
          option.textContent = doctor;
          doctorSelect.appendChild(option);
        });
      }

      timeSlotSelect.innerHTML = '<option value="">-- Select Time Slot --</option>';
    });

    // Show time slots when doctor is selected
    doctorSelect.addEventListener('change', () => {
      timeSlotSelect.innerHTML = '<option value="">-- Select Time Slot --</option>';
      timeSlots.forEach(slot => {
        const option = document.createElement('option');
        option.value = slot;
        option.textContent = slot;
        timeSlotSelect.appendChild(option);
      });
    });
    
</script>

</body>
</html>