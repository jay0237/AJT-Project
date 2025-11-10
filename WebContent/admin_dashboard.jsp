<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.healthcare.dao.PatientDAO" %>
<%@ page import="com.healthcare.dao.DoctorDAO" %>
<%@ page import="com.healthcare.dao.AppointmentDAO" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Healthcare Management System</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <%
        String userType = (String) session.getAttribute("userType");
        if (!"admin".equals(userType)) {
            response.sendRedirect("login.jsp?error=Please login as admin");
            return;
        }
        
        PatientDAO patientDAO = new PatientDAO();
        DoctorDAO doctorDAO = new DoctorDAO();
        AppointmentDAO appointmentDAO = new AppointmentDAO();
        
        List<com.healthcare.model.Patient> patients = patientDAO.getAllPatients();
        List<com.healthcare.model.Doctor> doctors = doctorDAO.getAllDoctors();
        List<com.healthcare.model.Appointment> appointments = appointmentDAO.getAllAppointments();
    %>
    
    <div class="container">
        <header class="dashboard-header">
            <h1>Admin Dashboard</h1>
            <div class="user-info">
                <span>Welcome, Administrator</span>
                <a href="index.jsp" class="btn btn-secondary">Logout</a>
            </div>
        </header>
        
        <div class="dashboard-content">
            <div class="stats-section">
                <div class="stat-card">
                    <h3>Total Patients</h3>
                    <p class="stat-number"><%= patients.size() %></p>
                </div>
                <div class="stat-card">
                    <h3>Total Doctors</h3>
                    <p class="stat-number"><%= doctors.size() %></p>
                </div>
                <div class="stat-card">
                    <h3>Total Appointments</h3>
                    <p class="stat-number"><%= appointments.size() %></p>
                </div>
            </div>
            
            <div class="dashboard-section">
                <h2>All Patients</h2>
                <% if (patients.isEmpty()) { %>
                    <p>No patients found.</p>
                <% } else { %>
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Date of Birth</th>
                                <th>Gender</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (com.healthcare.model.Patient patient : patients) { %>
                                <tr>
                                    <td><%= patient.getPatientId() %></td>
                                    <td><%= patient.getFirstName() %> <%= patient.getLastName() %></td>
                                    <td><%= patient.getEmail() %></td>
                                    <td><%= patient.getPhone() %></td>
                                    <td><%= patient.getDateOfBirth() %></td>
                                    <td><%= patient.getGender() %></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                <% } %>
            </div>
            
            <div class="dashboard-section">
                <h2>All Doctors</h2>
                <% if (doctors.isEmpty()) { %>
                    <p>No doctors found.</p>
                <% } else { %>
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Specialization</th>
                                <th>Department</th>
                                <th>Experience</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (com.healthcare.model.Doctor doctor : doctors) { %>
                                <tr>
                                    <td><%= doctor.getDoctorId() %></td>
                                    <td>Dr. <%= doctor.getFirstName() %> <%= doctor.getLastName() %></td>
                                    <td><%= doctor.getEmail() %></td>
                                    <td><%= doctor.getSpecialization() %></td>
                                    <td><%= doctor.getDepartment() %></td>
                                    <td><%= doctor.getExperience() %> years</td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                <% } %>
            </div>
            
            <div class="dashboard-section">
                <h2>All Appointments</h2>
                <% if (appointments.isEmpty()) { %>
                    <p>No appointments found.</p>
                <% } else { %>
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Date</th>
                                <th>Time</th>
                                <th>Patient ID</th>
                                <th>Doctor ID</th>
                                <th>Reason</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (com.healthcare.model.Appointment apt : appointments) { %>
                                <tr>
                                    <td><%= apt.getAppointmentId() %></td>
                                    <td><%= apt.getAppointmentDate() %></td>
                                    <td><%= apt.getAppointmentTime() %></td>
                                    <td><%= apt.getPatientId() %></td>
                                    <td><%= apt.getDoctorId() %></td>
                                    <td><%= apt.getReason() %></td>
                                    <td><span class="status status-<%= apt.getStatus().toLowerCase() %>"><%= apt.getStatus() %></span></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                <% } %>
            </div>
        </div>
    </div>
</body>
</html>

