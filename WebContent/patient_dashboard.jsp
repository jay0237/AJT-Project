<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.healthcare.model.Patient" %>
<%@ page import="com.healthcare.dao.AppointmentDAO" %>
<%@ page import="com.healthcare.dao.DoctorDAO" %>
<%@ page import="com.healthcare.model.Appointment" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Patient Dashboard - Healthcare Management System</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <%
        Patient patient = (Patient) session.getAttribute("patient");
        if (patient == null) {
            response.sendRedirect("login.jsp?error=Please login as patient");
            return;
        }
        
        AppointmentDAO appointmentDAO = new AppointmentDAO();
        DoctorDAO doctorDAO = new DoctorDAO();
        List<Appointment> appointments = appointmentDAO.getAppointmentsByPatientId(patient.getPatientId());
        
        String success = request.getParameter("success");
        String error = request.getParameter("error");
    %>
    
    <div class="container">
        <header class="dashboard-header">
            <h1>Patient Dashboard</h1>
            <div class="user-info">
                <span>Welcome, <%= patient.getFirstName() %> <%= patient.getLastName() %></span>
                <a href="index.jsp" class="btn btn-secondary">Logout</a>
            </div>
        </header>
        
        <% if (success != null) { %>
            <div class="alert alert-success"><%= success %></div>
        <% } %>
        
        <% if (error != null) { %>
            <div class="alert alert-error"><%= error %></div>
        <% } %>
        
        <div class="dashboard-content">
            <div class="dashboard-section">
                <h2>My Appointments</h2>
                
                <div class="appointment-form">
                    <h3>Book New Appointment</h3>
                    <form action="BookAppointmentServlet" method="post">
                        <div class="form-group">
                            <label for="doctorId">Select Doctor:</label>
                            <select name="doctorId" id="doctorId" required>
                                <option value="">Select a doctor</option>
                                <% for (com.healthcare.model.Doctor doctor : doctorDAO.getAllDoctors()) { %>
                                    <option value="<%= doctor.getDoctorId() %>">
                                        Dr. <%= doctor.getFirstName() %> <%= doctor.getLastName() %> - 
                                        <%= doctor.getSpecialization() %>
                                    </option>
                                <% } %>
                            </select>
                        </div>
                        
                        <div class="form-group">
                            <label for="appointmentDate">Date:</label>
                            <input type="date" name="appointmentDate" id="appointmentDate" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="appointmentTime">Time:</label>
                            <input type="time" name="appointmentTime" id="appointmentTime" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="reason">Reason:</label>
                            <textarea name="reason" id="reason" rows="3" required></textarea>
                        </div>
                        
                        <button type="submit" class="btn btn-primary">Book Appointment</button>
                    </form>
                </div>
                
                <div class="appointments-list">
                    <h3>My Appointment History</h3>
                    <% if (appointments.isEmpty()) { %>
                        <p>No appointments found.</p>
                    <% } else { %>
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Date</th>
                                    <th>Time</th>
                                    <th>Doctor</th>
                                    <th>Reason</th>
                                    <th>Status</th>
                                    <th>Notes</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% for (Appointment apt : appointments) { %>
                                    <tr>
                                        <td><%= apt.getAppointmentDate() %></td>
                                        <td><%= apt.getAppointmentTime() %></td>
                                        <td>
                                            <% 
                                                com.healthcare.model.Doctor doc = doctorDAO.getDoctorById(apt.getDoctorId());
                                                if (doc != null) {
                                                    out.print("Dr. " + doc.getFirstName() + " " + doc.getLastName());
                                                }
                                            %>
                                        </td>
                                        <td><%= apt.getReason() %></td>
                                        <td><span class="status status-<%= apt.getStatus().toLowerCase() %>"><%= apt.getStatus() %></span></td>
                                        <td><%= apt.getNotes() != null ? apt.getNotes() : "-" %></td>
                                    </tr>
                                <% } %>
                            </tbody>
                        </table>
                    <% } %>
                </div>
            </div>
            
            <div class="dashboard-section">
                <h2>My Profile</h2>
                <div class="profile-info">
                    <p><strong>Name:</strong> <%= patient.getFirstName() %> <%= patient.getLastName() %></p>
                    <p><strong>Email:</strong> <%= patient.getEmail() %></p>
                    <p><strong>Phone:</strong> <%= patient.getPhone() %></p>
                    <p><strong>Date of Birth:</strong> <%= patient.getDateOfBirth() %></p>
                    <p><strong>Address:</strong> <%= patient.getAddress() %></p>
                    <p><strong>Gender:</strong> <%= patient.getGender() %></p>
                </div>
            </div>
        </div>
    </div>
</body>
</html>

