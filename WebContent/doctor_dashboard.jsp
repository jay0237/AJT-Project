<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.healthcare.model.Doctor" %>
<%@ page import="com.healthcare.dao.AppointmentDAO" %>
<%@ page import="com.healthcare.dao.PatientDAO" %>
<%@ page import="com.healthcare.model.Appointment" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Dashboard - Healthcare Management System</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
    <%
        Doctor doctor = (Doctor) session.getAttribute("doctor");
        if (doctor == null) {
            response.sendRedirect("login.jsp?error=Please login as doctor");
            return;
        }
        
        AppointmentDAO appointmentDAO = new AppointmentDAO();
        PatientDAO patientDAO = new PatientDAO();
        List<Appointment> appointments = appointmentDAO.getAppointmentsByDoctorId(doctor.getDoctorId());
        
        String success = request.getParameter("success");
        String error = request.getParameter("error");
    %>
    
    <div class="container">
        <header class="dashboard-header">
            <h1>Doctor Dashboard</h1>
            <div class="user-info">
                <span>Welcome, Dr. <%= doctor.getFirstName() %> <%= doctor.getLastName() %></span>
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
                
                <% if (appointments.isEmpty()) { %>
                    <p>No appointments found.</p>
                <% } else { %>
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Date</th>
                                <th>Time</th>
                                <th>Patient</th>
                                <th>Reason</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (Appointment apt : appointments) { %>
                                <tr>
                                    <td><%= apt.getAppointmentDate() %></td>
                                    <td><%= apt.getAppointmentTime() %></td>
                                    <td>
                                        <% 
                                            com.healthcare.model.Patient patient = patientDAO.getPatientById(apt.getPatientId());
                                            if (patient != null) {
                                                out.print(patient.getFirstName() + " " + patient.getLastName());
                                            }
                                        %>
                                    </td>
                                    <td><%= apt.getReason() %></td>
                                    <td><span class="status status-<%= apt.getStatus().toLowerCase() %>"><%= apt.getStatus() %></span></td>
                                    <td>
                                        <form action="DoctorDashboardServlet" method="post" style="display: inline;">
                                            <input type="hidden" name="appointmentId" value="<%= apt.getAppointmentId() %>">
                                            <input type="hidden" name="action" value="updateStatus">
                                            <select name="status" onchange="this.form.submit()">
                                                <option value="Pending" <%= "Pending".equals(apt.getStatus()) ? "selected" : "" %>>Pending</option>
                                                <option value="Confirmed" <%= "Confirmed".equals(apt.getStatus()) ? "selected" : "" %>>Confirmed</option>
                                                <option value="Completed" <%= "Completed".equals(apt.getStatus()) ? "selected" : "" %>>Completed</option>
                                                <option value="Cancelled" <%= "Cancelled".equals(apt.getStatus()) ? "selected" : "" %>>Cancelled</option>
                                            </select>
                                        </form>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="6">
                                        <form action="DoctorDashboardServlet" method="post">
                                            <input type="hidden" name="appointmentId" value="<%= apt.getAppointmentId() %>">
                                            <input type="hidden" name="action" value="updateNotes">
                                            <div class="form-group">
                                                <label>Notes:</label>
                                                <textarea name="notes" rows="2"><%= apt.getNotes() != null ? apt.getNotes() : "" %></textarea>
                                                <button type="submit" class="btn btn-small">Update Notes</button>
                                            </div>
                                        </form>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                <% } %>
            </div>
            
            <div class="dashboard-section">
                <h2>My Profile</h2>
                <div class="profile-info">
                    <p><strong>Name:</strong> Dr. <%= doctor.getFirstName() %> <%= doctor.getLastName() %></p>
                    <p><strong>Email:</strong> <%= doctor.getEmail() %></p>
                    <p><strong>Phone:</strong> <%= doctor.getPhone() %></p>
                    <p><strong>Specialization:</strong> <%= doctor.getSpecialization() %></p>
                    <p><strong>Qualification:</strong> <%= doctor.getQualification() %></p>
                    <p><strong>Experience:</strong> <%= doctor.getExperience() %> years</p>
                    <p><strong>Department:</strong> <%= doctor.getDepartment() %></p>
                </div>
            </div>
        </div>
    </div>
</body>
</html>

