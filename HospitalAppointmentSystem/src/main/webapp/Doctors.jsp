 <%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>



<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Our Doctors</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

body {
  font-family: 'Poppins', sans-serif;
  background: linear-gradient(to right, #eef2f3, #f9fbfd);
  margin: 0;
  padding: 20px;
}

.intro {
  text-align: center;
  max-width: 800px;
  margin: 0 auto 50px;
  padding: 10px;
}

.intro h2 {
  font-size: 2rem;
  color: #1e3a8a;
  margin-bottom: 12px;
}

.intro p {
  color: #555;
  font-size: 1rem;
  line-height: 1.6;
}

.doctor-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr); /* Always two cards per row */
  gap: 25px;
}

.doctor-card {
  background: white;
  border-radius: 16px;
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  overflow: hidden;
  display: flex;
  flex-direction: column;
}

.doctor-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 12px 28px rgba(0, 0, 0, 0.1);
}

.doctor-info {
  padding: 20px;
  display: flex;
  gap: 15px;
}

.doctor-info img {
  width: 90px;
  height: 90px;
  border-radius: 12px;
  object-fit: cover;
  border: 2px solid #2d2e82;
}

.doctor-details h3 {
  margin: 0;
  color: #1e3a8a;
  font-size: 1.2rem;
}

.doctor-details p {
  margin: 4px 0;
  color: #333;
  font-size: 0.9rem;
}

.doctor-extra {
  padding: 0 20px 20px;
  font-size: 0.9rem;
  color: #555;
}

.doctor-extra span {
  display: block;
  margin-bottom: 6px;
}

.card-actions {
  padding: 0 20px 20px;
  display: flex;
  justify-content: flex-end;
  gap: 10px;
}

.btn {
  padding: 10px 16px;
  border-radius: 8px;
  font-size: 14px;
  border: none;
  cursor: pointer;
  text-decoration: none;
  transition: background-color 0.3s ease, transform 0.2s ease;
  display: flex;
  align-items: center;
  gap: 6px;
}

.btn-profile {
  background-color: #e1ecf4;
  color: #0366d6;
}

.btn-contact {
  background-color: #1e3a8a;
  color: white;
}

.btn:hover {
  transform: scale(1.05);
}

@media (max-width: 500px) {
  .doctor-info {
    flex-direction: column;
    align-items: center;
    text-align: center;
  }

  .card-actions {
    justify-content: center;
  }
}

  </style>
</head>

<%@include file="frontHeader.jsp" %>
<body>

  <div class="intro">
    <h2>Find the Best Doctors Near You</h2>
    <p>We’ve curated a list of highly experienced, top-rated doctors from various specializations. Whether you need a general checkup, specialist consultation, or emergency care — our platform connects you to trusted professionals with years of experience and excellent patient reviews.</p>
  </div>
  
  <br>

  <div class="doctor-grid">

    <!-- Doctor 1 -->
    <div class="doctor-card">
      <div class="doctor-info">
        <img src="images/doctors/doctor-02.jpg" alt="Dr. Michael Lee">
        <div class="doctor-details">
          <h3>Dr. Michael Lee</h3>
          <p>General Physician</p>
          <p>19+ years experience</p>
        </div>
      </div>
      <div class="doctor-extra">
        <span>💸 Fee: ₹500</span>
        <span>🗓️ Mon-Fri: 09:30 AM - 01:30 PM, 05:00 PM - 07:30 PM</span>
      </div>
      <div class="card-actions">
        
       <a class="btn btn-contact" href="Appointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a>
 </div>
    </div>

    <!-- Doctor 2 -->
    <div class="doctor-card">
      <div class="doctor-info">
        <img src="images/doctors/doctor-08.jpg" alt="Dr. Amir Rahman">
        <div class="doctor-details">
          <h3>Dr. Amir Rahman</h3>
          <p>Neurologist</p>
          <p>16+ years experience</p>
        </div>
      </div>
      <div class="doctor-extra">
        <span>💸 Fee: ₹450</span>
        <span>🗓️ Mon-Fri: 10:00 AM - 01:00 PM, 04:00 PM - 06:00 PM</span>
      </div>
      <div class="card-actions">
        <a class="btn btn-contact" href="Appointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a>
  </div>
    </div>

    <!-- Doctor 3 -->
    <div class="doctor-card">
      <div class="doctor-info">
        <img src="images/doctors/doctor-03.jpg" alt="Dr. Shailey Mishra">
        <div class="doctor-details">
          <h3>Dr. Shailey Mishra</h3>
          <p>Gynecologist</p>
          <p>27+ years experience</p>
        </div>
      </div>
      <div class="doctor-extra">
        <span>💸 Fee: ₹500</span>
        <span>🗓️ Mon-Fri: 09:30 AM - 01:30 PM, 05:00 PM - 07:30 PM</span>
      </div>
      <div class="card-actions">
        <a class="btn btn-contact" href="Appointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a>
  </div>
    </div>

    <!-- Doctor 4 -->
    <div class="doctor-card">
      <div class="doctor-info">
        <img src="images/doctors/doctor-05.jpg" alt="Dr. Raj Kapoor">
        <div class="doctor-details">
          <h3>Dr. Raj Kapoor</h3>
          <p>Orthopedic Surgeon</p>
          <p>42+ years experience</p>
        </div>
      </div>
      <div class="doctor-extra">
        <span>💸 Fee: ₹800</span>
        <span>🗓️ Mon-Fri: 10:00 AM - 12:00 PM, 05:00 PM - 07:30 PM</span>
      </div>
      <div class="card-actions">
        <a class="btn btn-contact" href="Appointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a>
 
      </div>
    </div>

  </div>
  
  
  <br>
  <div class="doctor-grid">

    <!-- Doctor 1 -->
    <div class="doctor-card">
      <div class="doctor-info">
        <img src="images/doctors/doctor-12.jpg" alt="Dr. John Smith">
        <div class="doctor-details">
          <h3>Dr. John Smith</h3>
          <p>Cardiologist</p>
          <p>19+ years experience</p>
        </div>
      </div>
      <div class="doctor-extra">
        <span>💸 Fee: ₹800</span>
        <span>🗓️ Mon-Fri: 09:30 AM - 01:30 PM, 05:00 PM - 07:30 PM</span>
      </div>
      <div class="card-actions">
        
        <a class="btn btn-contact" href="Appointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a>
 </div>
    </div>

    <!-- Doctor 2 -->
    <div class="doctor-card">
      <div class="doctor-info">
        <img src="images/doctors/doctor-thumb-10.jpg" alt="Dr. Amir Rahman">
        <div class="doctor-details">
          <h3>Dr. Priya Kumar</h3>
          <p>General Physician</p>
          <p>16+ years experience</p>
        </div>
      </div>
      <div class="doctor-extra">
        <span>💸 Fee: ₹450</span>
        <span>🗓️ Mon-Fri: 10:00 AM - 01:00 PM, 04:00 PM - 06:00 PM</span>
      </div>
      <div class="card-actions">
       <a class="btn btn-contact" href="Appointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a>
  </div>
    </div>

    <!-- Doctor 3 -->
    <div class="doctor-card">
      <div class="doctor-info">
        <img src="images/doctors/doctor-thumb-07.jpg" alt="Dr. Rina Mehta">
        <div class="doctor-details">
          <h3>Dr. Rina Mehta</h3>
          <p>Gynecologist</p>
          <p>27+ years experience</p>
        </div>
      </div>
      <div class="doctor-extra">
        <span>💸 Fee: ₹500</span>
        <span>🗓️ Mon-Fri: 09:30 AM - 01:30 PM, 05:00 PM - 07:30 PM</span>
      </div>
      <div class="card-actions">
        <a class="btn btn-contact" href="Appointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a>
  </div>
    </div>

    <!-- Doctor 4 -->
    <div class="doctor-card">
      <div class="doctor-info">
        <img src="images/doctors/doctor-thumb-09.jpg" alt="Dr. Raj Kapoor">
        <div class="doctor-details">
          <h3>Dr. Brian Singh</h3>
          <p>General Physician</p>
          <p>20+ years experience</p>
        </div>
      </div>
      <div class="doctor-extra">
        <span>💸 Fee: ₹400</span>
        <span>🗓️ Mon-Sat: 10:00 AM - 12:00 PM, 05:00 PM - 07:30 PM</span>
      </div>
      <div class="card-actions">
        <a class="btn btn-contact" href="Appointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a>
 </div>
    </div>
    
    
    <div class="doctor-card">
      <div class="doctor-info">
        <img src="images/doctors/doctor-11.jpg" alt="Dr.  Sid Mehta">
        <div class="doctor-details">
          <h3>Dr.Sid Mehta</h3>
          <p>Dentist</p>
          <p>27+ years experience</p>
        </div>
      </div>
      <div class="doctor-extra">
        <span>💸 Fee: ₹500</span>
        <span>🗓️ Mon-Fri: 09:30 AM - 01:30 PM, 05:00 PM - 07:30 PM</span>
      </div>
      <div class="card-actions">
        <a class="btn btn-contact" href="Appointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a>
  </div>
    </div>

    <!-- Doctor 4 -->
    <div class="doctor-card">
      <div class="doctor-info">
        <img src="images/doctors/doctor-01.jpg" alt="Dr. Raj Kapoor">
        <div class="doctor-details">
          <h3>Dr. Kiara Mehra</h3>
          <p>ENT Specialist and surgeon</p>
          <p>9+ years experience</p>
        </div>
      </div>
      <div class="doctor-extra">
        <span>💸 Fee: ₹400</span>
        <span>🗓️ Mon-Sat: 10:00 AM - 12:00 PM, 05:00 PM - 07:30 PM</span>
      </div>
      <div class="card-actions">
        <a class="btn btn-contact" href="Appointment.jsp"><i class="fas fa-calendar-check"></i> Book Appointment</a>
 </div>
    </div>

  </div>

</body>
<%@include file="frontFooter.jsp" %>
</html>
