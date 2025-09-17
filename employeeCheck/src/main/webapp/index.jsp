<%
	if(session.getAttribute("name")==null){
		response.sendRedirect("login.jsp");
	}
%>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
	<title>User Interaction</title>
	<link rel="stylesheet" href="./css/home.css">
	<link rel="stylesheet" href="alert/dist/sweetalert.css">
</head>
<body>
<!--<input type="hidden" id="status-index" value="<%= request.getAttribute("status") %>">-->
	<header>
        <p class="welcome">Welcome</p>
        <h4><%= session.getAttribute("name")%></h4>
        <a href="Logout" class="lo-btn">LogOut</a>
    </header>
	<div class="home-container">
		
        <h2>User Interaction</h2>
        <div class="check-container">
            <form action="SaveCheckInServlet" method="post" class="input-container frm-1">
                <label>Check In</label>
                <div class="input-group">
                    <input type="datetime-local" id="checkin-time" name="checkin-time">
        			<input type="hidden" name="user-email" value="<%= session.getAttribute("name") %>">
        			<button type="submit" class="btn-submit">submit</button>
                </div>
            </form>
            <form action="SaveCheckOutServlet" method="post" class="input-container frm-2">
                <label>Check Out</label>
                <div class="input-group">
                    <input type="datetime-local" id="checkout-time" name="checkout-time">
                    <input type="hidden" name="user-email" value="<%= session.getAttribute("name") %>" required>
                    <button type="submit" class="btn-submit">submit</button>
                </div>
            </form>
            <form action="submitTimeOff" method="post" class="input-container frm-3">
                <label>Time Off</label>
                <input type="number" id="timeoff-time" name="timeoff-time" placeholder="Hours Requested">
                <input type="hidden" name="user-email" value="<%= session.getAttribute("name") %>" required>	
                <div class="input-group">
                    <input type="date" id="timeoff-date" name="timeoff-date">
                    <button type="submit" class="btn-submit">submit</button>
                </div>
            </form>
        </div>
        <button class="check-pay">Check Pay</button>
    </div>
    
    
    
    <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
    
    <!-- Include SweetAlert JS -->
    <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
    
    <!-- Display SweetAlert dialog if the 'alert' attribute is present -->
    <% if (request.getAttribute("alert") != null) { %>
        <%= request.getAttribute("alert") %>
    <% } %>
    
    <script type="text/javascript">
        const checkPayBtn = document.querySelector(".check-pay");
        
        checkPayBtn.addEventListener('click',()=>{
        	window.location.href = "pay.jsp";
        })
        
    </script>
</body>
</html>