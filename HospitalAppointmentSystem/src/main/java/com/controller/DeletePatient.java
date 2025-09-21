package com.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dto.Hospital;
import com.model.HospitalModel;

/**
 * Servlet implementation class DeletePatient
 */
@WebServlet("/deleteRecords")
public class DeletePatient extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String AppoId = request.getParameter("id");
        HospitalModel model = new HospitalModel();

        if (AppoId != null) {
            try {
            	int id = Integer.parseInt(AppoId);
                boolean deleted = model.deletePatient(id);

                if (deleted) {
                	RequestDispatcher rd = request.getRequestDispatcher("/viewRecords");
                    rd.forward(request, response);
//                    response.sendRedirect("/viewRecords");
                } else {
                    response.sendRedirect("patientList.jsp?status=notfound");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect("patientList.jsp?status=invalidid");
            }
            

        } else {
            response.sendRedirect("patientList.jsp?status=missingid");
        }
    }
}



	
