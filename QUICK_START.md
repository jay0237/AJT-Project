# Quick Start Guide - Healthcare Management System

## ✅ Code Verification Complete

All code has been verified:
- ✅ All Java files have correct package declarations
- ✅ All servlets properly extend HttpServlet
- ✅ All imports are correct
- ✅ web.xml is properly configured
- ✅ JSP pages are syntactically correct
- ✅ No linter errors found

## 🚀 To Run the Application

### Option 1: Using Eclipse IDE (Recommended)

1. **Import Project:**
   - Open Eclipse
   - File → Import → Existing Projects into Workspace
   - Select: `C:\Users\Jay\Documents\healthcare`
   - Click Finish

2. **Configure Tomcat:**
   - Right-click project → Properties
   - Project Facets → Check "Dynamic Web Module" and "Java"
   - Set Target Runtime to Apache Tomcat v9.0
   - Apply and Close

3. **Add MySQL Connector:**
   - Download: https://dev.mysql.com/downloads/connector/j/
   - Place JAR in: `WebContent/WEB-INF/lib/mysql-connector-java-8.0.33.jar`

4. **Setup Database:**
   - Start MySQL server
   - Run `database_setup.sql` script
   - Update password in `src/com/healthcare/dao/DBConnection.java` (line 10)

5. **Run:**
   - Right-click project → Run As → Run on Server
   - Select Tomcat server
   - Application will open in browser

### Option 2: Manual Tomcat Deployment

1. **Build WAR file** (if using Maven):
   ```bash
   mvn clean package
   ```
   WAR will be in `target/HealthcareManagementSystem.war`

2. **Or create WAR manually:**
   - Copy entire `WebContent` folder
   - Add compiled classes from `src` to `WEB-INF/classes`
   - Zip as `HealthcareManagementSystem.war`

3. **Deploy:**
   - Copy WAR to `{TOMCAT_HOME}/webapps/`
   - Start Tomcat: `{TOMCAT_HOME}/bin/startup.bat`
   - Access: `http://localhost:8080/HealthcareManagementSystem/`

## 🔍 What to Check When Running

### 1. Homepage Test
- URL: `http://localhost:8080/HealthcareManagementSystem/`
- Should see: Welcome page with Login/Register buttons

### 2. Registration Test
- Click "Register"
- Fill form (Patient or Doctor)
- Submit
- Should redirect to login page with success message

### 3. Login Test
- Use credentials from database_setup.sql:
  - Patient: `john.doe@example.com` / `password`
  - Doctor: `jane.smith@example.com` / `password`
  - Admin: `admin@healthcare.com` / `admin123`

### 4. Dashboard Test
- After login, should see respective dashboard
- Patient: Can book appointments
- Doctor: Can view and update appointments
- Admin: Can view all data

## ⚠️ Common Issues

### Database Connection Error
- **Problem**: "Communications link failure"
- **Solution**: 
  - Check MySQL is running
  - Verify credentials in `DBConnection.java`
  - Ensure database `healthcare_db` exists

### 404 Error on Servlets
- **Problem**: Servlet not found
- **Solution**:
  - Check `web.xml` servlet mappings
  - Verify servlet classes are compiled
  - Check Tomcat logs for errors

### ClassNotFoundException: MySQL Driver
- **Problem**: "com.mysql.cj.jdbc.Driver not found"
- **Solution**:
  - Add MySQL Connector JAR to `WebContent/WEB-INF/lib/`
  - Restart Tomcat

### JSP Not Rendering
- **Problem**: Blank page or error
- **Solution**:
  - Check JSP files are in `WebContent/`
  - Verify JSP API is in classpath (provided by Tomcat)
  - Check browser console for errors

## 📝 Test Checklist

- [ ] Homepage loads
- [ ] Registration form works
- [ ] Login works for all user types
- [ ] Patient dashboard shows appointments
- [ ] Doctor dashboard shows appointments
- [ ] Admin dashboard shows all data
- [ ] Appointment booking works
- [ ] Status updates work (doctor)
- [ ] Logout works

## 🎯 Next Steps After Running

1. Test all user flows
2. Verify database operations
3. Check error handling
4. Test form validations
5. Verify session management

---

**Note**: Make sure MySQL server is running before starting the application!

