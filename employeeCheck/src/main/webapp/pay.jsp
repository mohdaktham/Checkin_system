<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Employee Salary</title>
    <link rel="stylesheet" href="./css/pay.css">
</head>
<body>
    <h1>Employee Salary</h1>
    <%
        String userEmail = (String) session.getAttribute("name");
        int hourlyRate = 20; // Hourly rate for regular hours
        int overtimeRate = 30; // Overtime rate
        String netPay = "0";
        String timeOffPay = "0";
        String overtimePay = "0";
        String totalHoursWorked = "0";
        String timeOffTaken = "0";

        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        try {
            // Establish database connection
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/employeecheck?useSSL=false", "root", "root");

            // Retrieve employee salary details from database
            stmt = con.prepareStatement("SELECT work_hours, time_off_hours FROM users WHERE uemail = ?");
            stmt.setString(1, userEmail);
            rs = stmt.executeQuery();

            if (rs.next()) {
                totalHoursWorked = rs.getString("work_hours");
                timeOffTaken = rs.getString("time_off_hours");

                // Calculate regular and overtime hours
                int totalHours = Integer.parseInt(totalHoursWorked);
                int timeOffHours = Integer.parseInt(timeOffTaken);
                int regularHours = totalHours - timeOffHours;
                int overtimeHours = Math.max(regularHours - 100, 0); // Maximum overtime hours capped at 100

                // Calculate net pay
                int netPayAmount = (regularHours * hourlyRate) + (overtimeHours * overtimeRate) - (timeOffHours);
                netPay = String.valueOf(netPayAmount);

                // Calculate time off pay
                int timeOffPayAmount = timeOffHours * hourlyRate;
                timeOffPay = String.valueOf(timeOffPayAmount);

                // Calculate overtime pay
                int overtimePayAmount = overtimeHours * overtimeRate;
                overtimePay = String.valueOf(overtimePayAmount);
            } else {
                System.out.println("No data found for user: " + userEmail);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            // Close result set, statement, and connection
            if (rs != null) {
                try {
                    rs.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (stmt != null) {
                try {
                    stmt.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
            if (con != null) {
                try {
                    con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    %>
    <div class="pay-container">
        <div class="pay-item">
            <span class="label highlighted">Net Pay:</span>
            <span class="value large">$<%= netPay %></span>
        </div>
        <div class="pay-item">
            <span class="label">Time Off Reduction:</span>
            <span class="value red">$<%= timeOffPay %></span>
        </div>
        <div class="pay-item">
            <span class="label">Overtime Pay:</span>
            <span class="value green">$<%= overtimePay %></span>
        </div>
        <div class="pay-item">
            <span class="label">Total Hours Worked:</span>
            <span class="value"><%= totalHoursWorked %> hours</span>
        </div>
        <div class="pay-item">
            <span class="label">Time Off Taken:</span>
            <span class="value"><%= timeOffTaken %> hours</span>
        </div>
    </div>
</body>
</html>

