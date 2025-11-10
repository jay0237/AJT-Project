package com.healthcare.servlet;

import com.healthcare.dao.PatientDAO;
import com.healthcare.dao.DoctorDAO;
import com.healthcare.model.Patient;
import com.healthcare.model.Doctor;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private PatientDAO patientDAO;
    private DoctorDAO doctorDAO;
    
    @Override
    public void init() throws ServletException {
        patientDAO = new PatientDAO();
        doctorDAO = new DoctorDAO();
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String userType = request.getParameter("userType");
        
        HttpSession session = request.getSession();
        
        if ("patient".equals(userType)) {
            Patient patient = patientDAO.loginPatient(email, password);
            if (patient != null) {
                session.setAttribute("patient", patient);
                session.setAttribute("userType", "patient");
                session.setAttribute("userId", patient.getPatientId());
                response.sendRedirect("patient_dashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?error=Invalid email or password");
            }
        } else if ("doctor".equals(userType)) {
            Doctor doctor = doctorDAO.loginDoctor(email, password);
            if (doctor != null) {
                session.setAttribute("doctor", doctor);
                session.setAttribute("userType", "doctor");
                session.setAttribute("userId", doctor.getDoctorId());
                response.sendRedirect("doctor_dashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?error=Invalid email or password");
            }
        } else if ("admin".equals(userType)) {
            // Simple admin check (in production, use proper admin table)
            if ("admin@healthcare.com".equals(email) && "admin123".equals(password)) {
                session.setAttribute("userType", "admin");
                response.sendRedirect("admin_dashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?error=Invalid admin credentials");
            }
        } else {
            response.sendRedirect("login.jsp?error=Invalid user type");
        }
    }
}

