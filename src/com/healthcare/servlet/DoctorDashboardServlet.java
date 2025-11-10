package com.healthcare.servlet;

import com.healthcare.dao.AppointmentDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/DoctorDashboardServlet")
public class DoctorDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private AppointmentDAO appointmentDAO;
    
    @Override
    public void init() throws ServletException {
        appointmentDAO = new AppointmentDAO();
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        String userType = (String) session.getAttribute("userType");
        
        if (!"doctor".equals(userType)) {
            response.sendRedirect("login.jsp?error=Please login as doctor");
            return;
        }
        
        String action = request.getParameter("action");
        int appointmentId = Integer.parseInt(request.getParameter("appointmentId"));
        
        if ("updateStatus".equals(action)) {
            String status = request.getParameter("status");
            if (appointmentDAO.updateAppointmentStatus(appointmentId, status)) {
                response.sendRedirect("doctor_dashboard.jsp?success=Status updated successfully");
            } else {
                response.sendRedirect("doctor_dashboard.jsp?error=Failed to update status");
            }
        } else if ("updateNotes".equals(action)) {
            String notes = request.getParameter("notes");
            if (appointmentDAO.updateAppointmentNotes(appointmentId, notes)) {
                response.sendRedirect("doctor_dashboard.jsp?success=Notes updated successfully");
            } else {
                response.sendRedirect("doctor_dashboard.jsp?error=Failed to update notes");
            }
        } else {
            response.sendRedirect("doctor_dashboard.jsp?error=Invalid action");
        }
    }
}

