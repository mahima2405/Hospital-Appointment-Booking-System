<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>DocCure - Book Top Doctors</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

     .hero {
    
      text-align: right;
      padding: 80px 20px 20px;
       background-image: url('images/Hospital.png');
      background-size: cover;
      background-position: center;
      width: 100vw;
      height: 100vh;
      background-repeat: no-repeat;
      overflow-x: hidden; 
      border: 2px solid black;
    }

.hero h1{
text-align:center;
}
    .hero-heading {
  font-size: 2rem;
  color: #ffffff;
  text-align: center;
  margin-top:13%;
  margin-left:40%;
  
}

.hero-subtext {
  color: #dddddd;
  font-size: 1.1rem;
  text-align: center;
  max-width: 700px;
  margin:0 auto;
  margin-left:45%;
  line-height: 1.6;
}
    
    
    

    .bg-image{
    image-size: full;
    }
    
    
    .doctor-specialties {
  display: flex;
  justify-content: space-evenly;
  align-items: center;
  flex-wrap: wrap; /* allows wrapping on smaller screens */
  gap: 20px; /* space between items */
  padding: 20px;
}

.doctor {
  text-align: center;
}

.doctor img {
  width: 100px;
  height: 100px;
  border-radius: 50%;
  background: #fff;
  box-shadow: 0 0 15px rgba(0,0,0,0.1);
  padding: 10px;
}
    
   .specialities{
   text-align:center;
   margin-top:5%;
   
   } 
   
    .appointment-banner {
      background-color: #f0eaff;
      border-radius: 16px;
      padding: 40px;
      max-width: 1000px;
      margin: 50px auto;
      display: flex;
      align-items: center;
      justify-content: space-between;
      flex-wrap: wrap;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.05);
    }

    .appointment-text {
      max-width: 500px;
    }

    .appointment-text h2 {
      color: #0d2d4f;
      font-size: 32px;
      margin-bottom: 20px;
    }

    .appointment-text p {
      font-size: 16px;
      color: #444;
      margin-bottom: 20px;
      line-height: 1.6;
    }

    .features {
      list-style: none;
      padding: 0;
      margin-bottom: 30px;
    }

    .features li {
      margin-bottom: 10px;
      font-size: 16px;
      color: #333;
    }

    .features li::before {
      content: '✔️';
      margin-right: 10px;
      color: #0d2d4f;
    }

    .book-btn {
      background-color: #0d2d4f;
      color: #fff;
      padding: 14px 28px;
      font-size: 16px;
      border: none;
      border-radius: 30px;
      cursor: pointer;
      text-decoration: none;
      transition: background-color 0.3s ease;
    }

    .book-btn:hover {
      background-color: #57369b;
    }

    .doctor-image {
      max-width: 400px;
      margin-top: 20px;
    }

    @media (max-width: 768px) {
      .appointment-banner {
        flex-direction: column;
        text-align: center;
      }

      .doctor-image {
        max-width: 100%;
      }
    }
 
  </style>
</head>

<%@include file="frontHeader.jsp" %>

<body class="p-1" >

    

  
<div class="container">

<section class="hero" >
<h2 class="hero-heading">Your Health, Our Mission</h2>
<p class="hero-subtext">
  At DocCure, we are committed to delivering trusted, compassionate, and world-class healthcare. With advanced technology and experienced doctors, your wellbeing is always in expert hands.
</p>
</section>



<div class="specialities">
 <h1 >Some Specialities</h1>
    <p> speacialized Doctors</p>
<div class="doctor-specialties" style="margin-top:3%;">
  <div class="doctor">
    <img src="images/specialities/specialities-01.png" alt="Urology">
    <p>Cardiology</p>
  </div>
  <div class="doctor">
    <img src="images/specialities/specialities-02.png" alt="Neurology">
    <p>Neurology</p>
  </div>
  <div class="doctor">
    <img src="images/specialities/specialities-03.png" alt="Orthopedics">
    <p>Orthopedics</p>
  </div>
  <div class="doctor">
    <img src="images/specialities/specialities-04.png" alt="Pediatrics">
    <p>Pediatrics</p>
  </div>
  <div class="doctor">
    <img src="images/specialities/specialities-05.png" alt="Dentistry">
    <p>Dentistry</p>
  </div>
</div>
</div>

<div class="appointment-banner">
    <div class="appointment-text">
      <h2>Consult a Doctor Online – Anytime, Anywhere!</h2>
      <ul class="features">
        <li>Get Trusted Medical Advice from Certified Doctors</li>
        <li>Book Instantly – No Waiting in Queues</li>
        <li>Insurance Friendly & Transparent Pricing</li>
      </ul>
      <p>With Doccure, getting medical help has never been easier. Skip the hassle of visiting clinics — now you can consult with qualified doctors from the comfort of your home. Our platform ensures secure video consultations, digital prescriptions, and follow-ups at your convenience.</p>
      <a href="Appointment.jsp" class="book-btn">📅 Book Appointment</a>
    </div>
    <div class="doctor-image">
      <img src="images/features/feature.png" alt="Doctors Illustration" style="width: 100%; border-radius: 12px;">
    </div>
  </div>




    
</body>
<%@include file="frontFooter.jsp" %>
</html>



