package com.healthcare.servlet;

import com.healthcare.dao.AppointmentDAO;
import com.healthcare.model.Appointment;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

@WebServlet("/BookAppointmentServlet")
public class BookAppointmentServlet extends HttpServlet {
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
        
        if (!"patient".equals(userType)) {
            response.sendRedirect("login.jsp?error=Please login as patient");
            return;
        }
        
        Integer patientId = (Integer) session.getAttribute("userId");
        int doctorId = Integer.parseInt(request.getParameter("doctorId"));
        String appointmentDateStr = request.getParameter("appointmentDate");
        String appointmentTimeStr = request.getParameter("appointmentTime");
        String reason = request.getParameter("reason");
        
        Date appointmentDate = Date.valueOf(appointmentDateStr);
        Time appointmentTime = Time.valueOf(appointmentTimeStr + ":00");
        
        Appointment appointment = new Appointment();
        appointment.setPatientId(patientId);
        appointment.setDoctorId(doctorId);
        appointment.setAppointmentDate(appointmentDate);
        appointment.setAppointmentTime(appointmentTime);
        appointment.setReason(reason);
        appointment.setStatus("Pending");
        
        if (appointmentDAO.bookAppointment(appointment)) {
            response.sendRedirect("patient_dashboard.jsp?success=Appointment booked successfully");
        } else {
            response.sendRedirect("patient_dashboard.jsp?error=Failed to book appointment");
        }
    }
}

