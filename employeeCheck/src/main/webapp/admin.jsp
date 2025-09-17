<%@ page import="java.util.List" %>
<%@ page import="com.uniquedeveloper.login.TimeOffRequest" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin Page</title>
    <link rel="stylesheet" href="./css/admin.css">
</head>

<body>
    <header>
        <a href="Logout" class="lo-btn">LogOut</a>
    </header>
    <form id="admin-form" action="ApproveTimeOff" method="post">
        <input type="hidden" id="admin-input" name="admin-input">
    </form>
    <h1>Administrator</h1>
    <form id="loadForm" action="timeofflistload">
    </form>
    <div class="time-off-container">
        <h3>Time off Requests</h3>
        <div class="time-off-list">
            <% 
                List<TimeOffRequest> timeOffRequests = (List<TimeOffRequest>) request.getAttribute("timeOffRequests");
                if (timeOffRequests != null && !timeOffRequests.isEmpty()) {
                    for (TimeOffRequest timeOffRequest : timeOffRequests) {
                        if ("pending".equals(timeOffRequest.getState())) {
            %>
            <div class="time-off-item">
                <div class="info">
                 <p class="toid"><%= timeOffRequest.getToid() %></p>
                    <p class="email"><%= timeOffRequest.getEmail() %></p>
                    <p class="date"><%= timeOffRequest.getDate() %></p>
                    <p class="hours"><%= timeOffRequest.getHours() %> hours</p>
                </div>
                <div class="actions">
                    <button type="button" class="approve-btn" onclick="approveRequest('<%= timeOffRequest.getToid() %>')">Approve</button>
                    <button class="deny-btn">Deny</button>
                </div>
            </div>
            <%
                        }
                    }
                } else {
            %>
            <p>No pending time off requests found</p>
            <%
                }
            %>
        </div>
    </div>
    
    <%
        boolean loadcheck = (boolean) session.getAttribute("pageLoaded");
    %>
    <script>
        if(!<%= loadcheck %>){
            document.getElementById("loadForm").submit();
            console.log("loaded")
            <% session.setAttribute("pageLoaded", true);%>
        }
        
        function approveRequest(email) {
            document.getElementById("admin-input").value = email;
            document.getElementById("admin-form").submit();
        }
    </script>
</body>
</html>

