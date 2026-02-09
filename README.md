# Checkin_system

A Java web application for **employee check-in and time-off management**.

## Overview

- **Employee check-in** – staff login and check-in flow
- **Admin** – admin login and management of time-off requests
- **Time-off requests** – employees request time off by date and hours; admins approve/reject
- **Pay** – pay-related view (`pay.jsp`)
- **Database** – MySQL database `employeecheck` (schema in `db.sql`)

## Tech Stack

- **Java** web app (JSP)
- **MySQL** (database dump in `db.sql`)
- **Tomcat** (or similar servlet container) to run the webapp

## Project Layout

```
Checkin_system/
├── db.sql              # MySQL schema and seed data for `employeecheck`
├── employeeCheck/
│   └── src/main/webapp/
│       ├── index.jsp   # Landing / employee entry
│       ├── login.jsp   # Login
│       ├── adminlogin.jsp
│       ├── admin.jsp   # Admin panel
│       ├── pay.jsp
│       └── WEB-INF/lib/
│           └── mysql-connector-java-8.0.11.jar
└── README.md
```

## Database Setup

1. Create MySQL database and user if needed.
2. Load the schema and data:
   ```bash
   mysql -u your_user -p < db.sql
   ```
3. Configure the app’s DB connection (e.g. in `WEB-INF` or app config) to use the `employeecheck` database.

## Running the Application

1. Build the Java web application (e.g. export as WAR or run from IDE).
2. Deploy to a servlet container (e.g. Apache Tomcat).
3. Open the app in a browser (e.g. `http://localhost:8080/employeeCheck/`).

Default admin (from dump): `admin@gmail.com` / `123` — change in production.

---

*For detailed deployment or IDE setup, add steps here.*
