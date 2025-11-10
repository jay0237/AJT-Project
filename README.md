# Healthcare Management System

A Java EE Dynamic Web Application for managing healthcare operations including patient registration, doctor management, and appointment booking.

## Technologies Used

- **Frontend**: JSP, HTML, CSS, JavaScript
- **Backend**: Java Servlets, JDBC
- **Database**: MySQL
- **Server**: Apache Tomcat 9.0 or later
- **Build Tool**: Maven (optional)

## Project Structure

```
HealthcareManagementSystem/
├── src/                             # Java source files
│   ├── com.healthcare.dao/          # Database access objects
│   ├── com.healthcare.model/         # JavaBeans / Models
│   ├── com.healthcare.servlet/       # Servlets (Controllers)
│   └── com.healthcare.util/          # Helper/Utility classes
│
├── WebContent/                      # Frontend (View Layer)
│   ├── WEB-INF/
│   │   ├── web.xml                  # Deployment descriptor
│   │   └── lib/                     # JAR files (MySQL connector, etc.)
│   ├── assets/                      # Static resources
│   │   ├── css/
│   │   └── js/
│   └── *.jsp                        # JSP pages
│
└── pom.xml                          # Maven configuration (optional)
```

## Setup Instructions

### 1. Database Setup

1. Install MySQL if not already installed
2. Create the database and tables by running the SQL script:
   ```sql
   mysql -u root -p < database_setup.sql
   ```
   Or manually execute the SQL commands in `database_setup.sql`

3. Update database credentials in `src/com/healthcare/dao/DBConnection.java`:
   ```java
   private static final String URL = "jdbc:mysql://localhost:3306/healthcare_db";
   private static final String USERNAME = "root";
   private static final String PASSWORD = "your_password";
   ```

### 2. Eclipse Setup

1. Import the project into Eclipse:
   - File → Import → Existing Projects into Workspace
   - Select the project directory

2. Configure Tomcat Server:
   - Right-click project → Properties → Project Facets
   - Ensure "Dynamic Web Module" and "Java" are checked
   - Set Target Runtime to Apache Tomcat v9.0

3. Add MySQL Connector JAR:
   - Download MySQL Connector/J from MySQL website
   - Place it in `WebContent/WEB-INF/lib/` directory
   - Or use Maven to manage dependencies

### 3. Maven Setup (Optional)

If using Maven:

1. Install Maven if not already installed
2. Build the project:
   ```bash
   mvn clean install
   ```
3. Deploy to Tomcat:
   ```bash
   mvn tomcat7:deploy
   ```

### 4. Run the Application

1. Start Apache Tomcat server
2. Deploy the project to Tomcat
3. Access the application at:
   ```
   http://localhost:8080/HealthcareManagementSystem/
   ```

## Default Credentials

### Admin
- Email: `admin@healthcare.com`
- Password: `admin123`

### Sample Patient (from database_setup.sql)
- Email: `john.doe@example.com`
- Password: `password`

### Sample Doctor (from database_setup.sql)
- Email: `jane.smith@example.com`
- Password: `password`

**Note**: Change default passwords in production!

## Features

### For Patients
- User registration and login
- Book appointments with doctors
- View appointment history
- View personal profile

### For Doctors
- User registration and login
- View appointments
- Update appointment status
- Add notes to appointments
- View personal profile

### For Administrators
- View all patients
- View all doctors
- View all appointments
- System overview with statistics

## Database Schema

### Tables
- **patients**: Stores patient information
- **doctors**: Stores doctor information
- **appointments**: Stores appointment details
- **prescriptions**: Stores prescription information

## Security Notes

- Passwords are hashed using SHA-256 (implemented in `PasswordEncryptor.java`)
- For production, consider using stronger hashing algorithms (BCrypt, Argon2)
- Implement proper session management
- Add input validation and sanitization
- Use prepared statements to prevent SQL injection (already implemented)

## Troubleshooting

### Database Connection Issues
- Verify MySQL is running
- Check database credentials in `DBConnection.java`
- Ensure MySQL Connector JAR is in `WEB-INF/lib/`

### Servlet Not Found
- Verify `web.xml` has correct servlet mappings
- Check servlet annotations (if using annotations)
- Ensure servlet classes are compiled

### JSP Not Rendering
- Check JSP files are in `WebContent/` directory
- Verify JSP API is in classpath
- Check Tomcat server logs for errors

## License

This project is for educational purposes.

## Author

Healthcare Management System - Java EE Project

