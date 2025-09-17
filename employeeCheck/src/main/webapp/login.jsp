<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
	<title>Login</title>
    <link rel="stylesheet" href="./css/login.css">
    <link rel="stylesheet" href="alert/dist/sweetalert.css">
</head>
<body>
<input type="hidden" id="status" value="<%= request.getAttribute("status") %>">
	<div class="login-container">
       <h2>User Login</h2>
       <form action="login" method="post">
           <div class="input-group">
               <label for="email">Email:</label>
               <input type="email" id="email" name="email" required>
           </div>
           <div class="input-group">
               <label for="password">Password:</label>
               <input type="password" id="password" name="password" required>
           </div>
           <button type="submit" class="btn-login">Login</button>
       </form>
       <button class="btn-admin">Admin</button>
    </div>
    
    <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
    
    <script type="text/javascript">
    	var status = document.getElementById("status").value;
    	if(status == "failed"){
    		swal("Sorry", "Wrong Username or Password", "error");
    	}
    	
		const adminBtn = document.querySelector(".btn-admin");
        
		adminBtn.addEventListener('click',()=>{
        	window.location.href = "adminlogin.jsp";
        })
    </script>
    
</body>
</html> 