<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Footer</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <style>
    .footer {
      background-color: #ffffff;
      color: #333333;
      padding: 20px 15px;
      font-family: 'Segoe UI', sans-serif;
      border-top: 1px solid #ccc;
      font-size: 14px;
    }

    .footer-container {
      display: flex;
      justify-content: space-between;
      flex-wrap: wrap;
      max-width: 1100px;
      margin: 0 auto;
    }

    .footer-column {
      flex: 1;
      min-width: 200px;
      margin: 10px;
    }

    .footer-column h4 {
      font-size: 15px;
      margin-bottom: 10px;
      color: #0d2d4f;
    }

    .footer-column p,
    .footer-column li {
      margin: 5px 0;
      color: #444;
      line-height: 1.4;
    }

    .footer-column ul {
      list-style: none;
      padding: 0;
      margin: 0;
    }

    .footer-column li i {
      margin-right: 6px;
      color: #0d2d4f;
    }

    .footer-bottom {
      text-align: center;
      margin-top: 15px;
      color: #888;
      font-size: 13px;
    }

    @media (max-width: 768px) {
      .footer-container {
        flex-direction: column;
        text-align: center;
      }

      .footer-column {
        margin: 10px 0;
      }
    }
  </style>
</head>

<body>
<footer class="footer">

  <div class="footer-container">
    <!-- Contact Info -->
    <div class="footer-column">
      <h4>Contact Us</h4>
      <p><i class="fa fa-envelope"></i> docCure@gmail.com</p>
      <p><i class="fa fa-phone"></i> +91 8042756985</p>
    </div>

    <!-- Opening Hours -->
    <div class="footer-column">
      <h4>Opening Hours</h4>
      <ul>
        <li><i class="fa fa-clock"></i> Mon–Sun: 09:00 AM – 12:00 PM</li>
      </ul>
    </div>

    <!-- Emergency Support -->
    <div class="footer-column">
      <h4>Emergency Support</h4>
      <ul>
        <li><i class="fa fa-user-md"></i> Dr. Raj Kapoor – Ortho</li>
        <li><i class="fa fa-user-md"></i> Dr. Amir Rahman – Neuro</li>
        <li><i class="fa fa-user-md"></i> Dr. Shailey Mishra – Women Care</li>
        <li><i class="fa fa-hospital"></i> ICU, Ambulance, Trauma</li>
      </ul>
    </div>
  </div>

  

</footer>
</body>
</html>