package com.controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dto.Hospital;
import com.model.HospitalModel;

@WebServlet("/viewRecords")
public class Getpatients extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		ArrayList<Hospital> list = new ArrayList<Hospital>();
		HospitalModel hm  = new HospitalModel();
		list = hm.showData();
		
		if(list != null ) {
				RequestDispatcher rd = request.getRequestDispatcher("patientList.jsp");
				request.setAttribute("plist", list);
				rd.forward(request, response);
		}else {
			
		}
			
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

}
