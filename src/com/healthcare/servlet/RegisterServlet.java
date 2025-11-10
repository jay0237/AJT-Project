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
import java.io.IOException;
import java.sql.Date;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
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
        
        String userType = request.getParameter("userType");
        
        if ("patient".equals(userType)) {
            registerPatient(request, response);
        } else if ("doctor".equals(userType)) {
            registerDoctor(request, response);
        } else {
            response.sendRedirect("register.jsp?error=Invalid user type");
        }
    }
    
    private void registerPatient(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String dateOfBirthStr = request.getParameter("dateOfBirth");
        String address = request.getParameter("address");
        String gender = request.getParameter("gender");
        
        Date dateOfBirth = Date.valueOf(dateOfBirthStr);
        
        Patient patient = new Patient();
        patient.setFirstName(firstName);
        patient.setLastName(lastName);
        patient.setEmail(email);
        patient.setPassword(password);
        patient.setPhone(phone);
        patient.setDateOfBirth(dateOfBirth);
        patient.setAddress(address);
        patient.setGender(gender);
        
        if (patientDAO.registerPatient(patient)) {
            response.sendRedirect("login.jsp?success=Registration successful. Please login.");
        } else {
            response.sendRedirect("register.jsp?error=Registration failed. Email might already exist.");
        }
    }
    
    private void registerDoctor(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String specialization = request.getParameter("specialization");
        String qualification = request.getParameter("qualification");
        int experience = Integer.parseInt(request.getParameter("experience"));
        String department = request.getParameter("department");
        
        Doctor doctor = new Doctor();
        doctor.setFirstName(firstName);
        doctor.setLastName(lastName);
        doctor.setEmail(email);
        doctor.setPassword(password);
        doctor.setPhone(phone);
        doctor.setSpecialization(specialization);
        doctor.setQualification(qualification);
        doctor.setExperience(experience);
        doctor.setDepartment(department);
        
        if (doctorDAO.registerDoctor(doctor)) {
            response.sendRedirect("login.jsp?success=Registration successful. Please login.");
        } else {
            response.sendRedirect("register.jsp?error=Registration failed. Email might already exist.");
        }
    }
}

