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
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  margin: 0;
  background-color: #f4fdfd;
  color: #333;
  line-height: 1.6;
}

.header {
  background-color: #0d2d4f;
  color: #fff;
  text-align: center;
  padding: 50px 20px;
}

.about-section, .gallery-section, .facilities-section {
  padding: 40px 20px;
  max-width: 1100px;
  margin: auto;
}

.about-content {
  display: flex;
  flex-wrap: wrap;
  gap: 30px;
  align-items: center;
}

.hospital-image {
  width: 100%;
  
 -- max-width: 500px;
  border-radius: 12px;
  box-shadow: 0 4px 8px rgba(0,0,0,0.1);
}

.gallery-section h2,
.facilities-section h2 {
  text-align: center;
  margin-bottom: 30px;
}

.gallery {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 25px;
}

.gallery img {
  width: 100%;
  height: 180px;
  object-fit: cover;
  border-radius: 10px;
  box-shadow: 0 2px 5px rgba(0,0,0,0.1);
}

.gallery p {
  text-align: center;
  margin-top: 10px;
  font-size: 14px;
}


.facilities-section ul {
  list-style: none;
  padding: 0;
  max-width: 700px;
  margin: auto;
}

.facilities-section li {
  padding: 12px;
  background-color: #e6f7f8;
  border-left: 5px solid #00a3b3;
  margin-bottom: 10px;
  font-weight: 500;
}

.footer {
  background-color: #004d61;
  color: white;
  text-align: center;
  padding: 15px 0;
  font-size: 14px;
}
</style>




<%@include file="frontHeader.jsp" %>



<body>

<header class="header">
    <h1>Welcome to Doccure Hospital</h1>
    <p>Excellence in Care. Compassion in Service.</p>
  </header>

  <section class="about-section">
    <div class="about-content">
      <img src="images/search-bg.png" alt="Hospital Building" class="hospital-image">
      <div>
        <h2>About Doccure</h2>
        <p>
          At <strong>Doccure</strong>, we believe that healthcare is not just about treating illness — it’s about restoring lives and nurturing hope.
          With cutting-edge technology, world-class doctors, and a commitment to personalized care, we stand as one of the most trusted names in modern medicine.
        </p>
        <p>
          Our patient-centric approach, ethical standards, and dedication to continuous improvement have earned us the faith of thousands.
          Whether it's a minor consultation or critical surgery, we serve every patient with compassion and excellence.
        </p>
      </div>
    </div>
  </section>

  <section class="gallery-section">
    <h2>Inside Our Hospital</h2>
    <div class="gallery">
      <div>
        <img src="images/features/feature-05.jpg" alt="Operation Theatre">
        <p><strong>State-of-the-Art Operation Theatre</strong> – Equipped for all types of surgeries with utmost precision and safety.</p>
      </div>
      <div>
        <img src="images/features/feature-03.jpg" alt="Patient Care">
        <p><strong>Compassionate Patient Care</strong> – We make healing a warm, humane experience.</p>
      </div>
      <div>
        <img src="images/features/feature-04.jpg" alt="Lab Facility">
        <p><strong>Advanced Diagnostics Lab</strong> – Fast, reliable, and highly accurate testing solutions.</p>
      </div>
      <div>
        <img src="images/features/feature-06.jpg" alt="Medical Store">
        <p><strong>Fully Stocked Pharmacy</strong> – Get all your medicines conveniently under one roof.</p>
      </div>
       <div>
        <img src="images/features/feature.png" alt="Online appointment booking">
        <p><strong>Online Appointmnet booking</strong>- <strong>Doccure</strong> offers easy and secure <strong>online appointment booking</strong>, so you can schedule your consultations anytime, anywhere—without waiting in long queues.
        </p>
      </div>
      <div>
        <img src="images/features/feature-01.jpg" alt="clean">
        <p>
  <strong>Committed to Clean Care- Doccure</strong> ensures a clean, hygienic, and safe environment with strict sanitation and health protocols for every patient.
</p>

      </div>
    </div>
  </section>

  <section class="facilities-section">
    <h2>Why Choose Doccure?</h2>
    <ul>
      <li>✔ Highly experienced doctors across all specialties</li>
      <li>✔ 24x7 Emergency & Trauma services</li>
      <li>✔ Digital appointment booking and EHR systems</li>
      <li>✔ Private deluxe rooms and ICU facilities</li>
      <li>✔ Patient education and wellness programs</li>
      <li>✔ ISO certified hygiene and safety protocols</li>
    </ul>
  </section>

</body>
<%@include file="frontFooter.jsp"%>
</html>