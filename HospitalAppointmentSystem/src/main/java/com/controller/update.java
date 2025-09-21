package com.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dto.Hospital;
import com.model.HospitalModel;

@WebServlet("/Update")
public class update extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id=Integer.parseInt(request.getParameter("id"));
		HospitalModel model  = new HospitalModel();
		Hospital h= model.getAPatient(id);
		RequestDispatcher rd= request.getRequestDispatcher("update.jsp");
		request.setAttribute("patient", h);
		rd.forward(request, response);
	}

	
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int id = Integer.parseInt(req.getParameter("id"));
		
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

		HospitalModel model = new HospitalModel();
		Hospital h = new Hospital(fullname, gender, Age, Email, Phone, Address, Purpose, Doctor, Date, Time, Note);
         h.setId(id);
         int i= model.update(h);
         
         
         
         HttpSession session = req.getSession();
         if (i != 0) {
             session.setAttribute("msg", "Record updated successfully");
         } else {
             session.setAttribute("msg", "Record not updated");
         }
         resp.sendRedirect("patientList.jsp");
       /* 
         session.setAttribute("patientId", h.getId()); // assuming h is the saved Hospital object
*/
         
        /* ArrayList<Hospital> al=model.showData();
         RequestDispatcher rd=req.getRequestDispatcher("patientList.jsp");
         if(i!=0) {
        	 req.setAttribute("msg", "record updated successfully");
        	 req.setAttribute("LIST", al);
         }else {
        	 req.setAttribute("msg", "Record Not Upated");
 			req.setAttribute("LIST", al);
         }
         
         rd.forward(req,resp);*/
	}
}
