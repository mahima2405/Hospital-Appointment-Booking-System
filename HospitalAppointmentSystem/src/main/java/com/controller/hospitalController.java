package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dto.Hospital;
import com.model.HospitalModel;

@WebServlet("/bookappo")
public class hospitalController extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub

	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		

		String fullname = req.getParameter("fullName");
		String gender = req.getParameter("gender");
		int Age = Integer.parseInt(req.getParameter("age"));
		String Email = req.getParameter("email");
		Long Phone = Long.parseLong(req.getParameter("phone"));
		String Address = req.getParameter("address");
		String Purpose = req.getParameter("purpose");
		String Doctor = req.getParameter("doctor");
		String Date = req.getParameter("date");
		String Time = req.getParameter("timeSlot");
		String Note = req.getParameter("notes");

		HospitalModel hm = new HospitalModel();
		Hospital h = new Hospital(fullname, gender, Age, Email, Phone, Address, Purpose, Doctor, Date, Time, Note);

		int i = hm.insertRecord(h);
		List<Hospital> list = hm.showData();
		req.setAttribute("List", list);

		if (i != 0) {
			RequestDispatcher rd = req.getRequestDispatcher("successful.jsp");
			rd.forward(req, resp);
		}

			else {
				req.setAttribute("errorMessage", "Submission failed. Please check your input and try again.");
				RequestDispatcher rd = req.getRequestDispatcher("Appointment.jsp");
				rd.forward(req, resp);
			}
	}
}


