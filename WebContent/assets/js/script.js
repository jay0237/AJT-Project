// Toggle form fields based on user type selection
function toggleFormFields() {
    const userType = document.getElementById('userType').value;
    const patientFields = document.getElementById('patientFields');
    const doctorFields = document.getElementById('doctorFields');
    
    if (userType === 'patient') {
        patientFields.style.display = 'block';
        doctorFields.style.display = 'none';
        
        // Make patient fields required
        document.getElementById('dateOfBirth').required = true;
        document.getElementById('address').required = true;
        document.getElementById('gender').required = true;
        
        // Make doctor fields not required
        document.getElementById('specialization').required = false;
        document.getElementById('qualification').required = false;
        document.getElementById('experience').required = false;
        document.getElementById('department').required = false;
    } else if (userType === 'doctor') {
        patientFields.style.display = 'none';
        doctorFields.style.display = 'block';
        
        // Make doctor fields required
        document.getElementById('specialization').required = true;
        document.getElementById('qualification').required = true;
        document.getElementById('experience').required = true;
        document.getElementById('department').required = true;
        
        // Make patient fields not required
        document.getElementById('dateOfBirth').required = false;
        document.getElementById('address').required = false;
        document.getElementById('gender').required = false;
    }
}

// Set minimum date for appointment booking (today)
document.addEventListener('DOMContentLoaded', function() {
    const appointmentDateInput = document.getElementById('appointmentDate');
    if (appointmentDateInput) {
        const today = new Date().toISOString().split('T')[0];
        appointmentDateInput.setAttribute('min', today);
    }
});

// Form validation
function validateForm(formId) {
    const form = document.getElementById(formId);
    if (form) {
        form.addEventListener('submit', function(e) {
            if (!form.checkValidity()) {
                e.preventDefault();
                e.stopPropagation();
            }
            form.classList.add('was-validated');
        });
    }
}

// Initialize form validation on page load
document.addEventListener('DOMContentLoaded', function() {
    validateForm('registerForm');
});

