MEDNEX VIP - PREMIUM PHARMACY MANAGEMENT
========================================

STACK
- Java 17+
- JSP / Jakarta Servlet 6.1
- Maven WAR
- Apache Tomcat 11
- SQL Server + Microsoft JDBC Driver
- CSS / JavaScript (responsive premium UI)

FEATURES
1. Executive dashboard: KPI, stock health, quick actions, attention list.
2. Medicine management: list, search/filter, create, delete, stock thresholds,
   purchase/sale price, manufacturer, expiry date.
3. POS: select medicine, quantity, live total calculation, stock validation,
   stock deduction, current-session transaction list.
4. Alerts: low-stock and expiry-within-90-days / expired medicines.
5. Reports: inventory value, cost value, gross potential difference,
   category distribution, printable report.

IMPORTANT DATA MODES
- If MEDNEX_DB_URL is NOT configured, the application runs in DEMO MODE
  with sample medicines held in server memory. Changes reset when Tomcat restarts.
- To enable persistent SQL Server storage, run database/mednex.sql in SSMS,
  then set these environment variables for the Tomcat server process:
    MEDNEX_DB_URL=jdbc:sqlserver://localhost:1433;databaseName=MEDNEX_DB;encrypt=true;trustServerCertificate=true
    MEDNEX_DB_USER=your_sql_login
    MEDNEX_DB_PASSWORD=your_sql_password
  Use your actual SQL Server instance/port and credentials. Do not commit passwords.
- In Eclipse: Servers view > double-click Tomcat > Open launch configuration >
  Environment tab > New... add the three variables > Apply and Close > Restart.
  If your SQL Server uses Windows Authentication, configure an appropriate JDBC
  integratedSecurity setup and driver environment; easiest for this project is a
  dedicated SQL login with access to MEDNEX_DB.
- SQL Server must be running and reachable by the Eclipse/Tomcat process.

IMPORT INTO ECLIPSE
1. Extract the ZIP to a new folder (do not overwrite the old MEDNEX project).
2. Eclipse > File > Import > Maven > Existing Maven Projects.
3. Browse to the extracted MEDNEX_Pro_Eclipse folder containing pom.xml.
4. Finish; wait for Maven dependencies to download.
5. Set project JRE to JDK 17 or 21:
   Right click project > Properties > Java Build Path / Java Compiler.
6. Servers > right-click Tomcat v11 > Add and Remove > add this project.
7. Right-click Tomcat > Clean, then Publish, then Restart.
8. Open:
   Home:      http://localhost:8081/MEDNEX/
   Dashboard: http://localhost:8081/MEDNEX/dashboard
   Medicines: http://localhost:8081/MEDNEX/admin/medicines
   POS:       http://localhost:8081/MEDNEX/pos
   Alerts:    http://localhost:8081/MEDNEX/alerts
   Reports:   http://localhost:8081/MEDNEX/reports
   Change 8081 to the HTTP port shown in the Tomcat server configuration.

ECLIPSE / TOMCAT TROUBLESHOOTING
- Run the Tomcat server itself, not Run As > Run on Server on a JSP file.
- If ports 8005/8080 are occupied, stop the other Tomcat process or change ports
  in the Tomcat server editor. Do not start two Tomcat instances on same ports.
- If JSP shows without styles, verify /MEDNEX/css/style.css opens in browser,
  then Project > Clean, Servers > Clean, Publish, Restart, and Ctrl+Shift+R.
- If Maven dependency download fails, right-click project > Maven > Update Project.
- The application context is /MEDNEX because finalName in pom.xml is MEDNEX.

SECURITY / SCOPE NOTES
- This is a learning/demo application, not production hospital software.
- No user authentication/authorization, CSRF protection, batch/lot-level inventory,
  prescription validation, tax invoice integration, or audit workflow is implemented.
- Demo-mode data is in-memory only. SQL Server mode persists medicines and POS
  sale records. The report page currently focuses on inventory analytics; it does
  not yet calculate a full period-based revenue dashboard.
- Validate medicine, prescription, and dispensing rules with qualified personnel
  before any real-world use.


MEDNEX PUBLIC WEBSITE UPDATE - HOSPITAL EXPERIENCE
==================================================
The homepage (src/main/webapp/index.jsp) has been redesigned with inspiration
from the information architecture of the supplied Nam Sai Gon hospital website:
- sticky header and clear navigation
- prominent quick appointment form
- specialties and medical team sections
- patient-story cards
- customer review cards
- health package / promotion cards
- complete contact/footer area
- scroll reveal, mobile navigation and floating booking shortcut

The hero/doctor image is bundled locally at:
  src/main/webapp/images/mednex-doctors.png
It does not rely on an external image URL.

IMPORTANT:
- The appointment form is a FRONT-END DEMO only. It validates required fields
  and shows a confirmation message in the browser. It does not submit to a
  Servlet, save to SQL Server, or create a real appointment.
- Patient stories, reviews, reviewer names, ratings, and promotion prices on
  this homepage are sample/demo content, not real testimonials or actual prices.
- Contact details are intentionally shown as "update by deployment" placeholders.
- This is a student demonstration interface, not a real hospital booking service.

RUN:
Import this extracted folder as Maven > Existing Maven Projects in Eclipse.
Add the project to Tomcat 11, publish, restart, then open:
  http://localhost:8081/MEDNEX/
Use the HTTP port configured in your Eclipse Tomcat server.
