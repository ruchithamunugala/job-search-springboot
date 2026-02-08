<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<style type="text/css">

.title{
text-align:center;
font-size:40px;
font-family:cataneo Bt;
background-color:gray;
padding:10px;
}

ul{
list-style-type:none;
margin:0px;
padding:0px;
background-color:black;
overflow:hidden;
}

li{
float:left;
}

li a{
display:block;
padding:14px 18px;
color:white;
text-decoration:none;
}

li a:hover{
background-color:gray;
}

.header{
margin-left:-10px;
margin-right:-10px;
}
</style>

<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Job Search Application</title>
</head>
<body>

<div class="header">
	<div class="title">Job Search Application</div>
	<div class="container">
		<ul>
			<li><a href="/login">Login</a></li>
			<li><a href="/jobs">Job Details</a></li>
		</ul>
	</div>
</div>
 <div align="center">
		<h1 align="center" id="heading" >Job Search Application</h1>
<h1 id="error" >${SPRING_SECURITY_LAST_EXCEPTION.message }</h1>


<form action="/login" class="form" method="post">

<table>
    <tr><td colspan="2" id="formheader"> Login Form</td></tr>
    <tr>
        <td>
           <input type="text" name="username" placeholder="UserName" required>
        </td>
    </tr>
    <tr>
        <td>
            <input type="password" name="password" placeholder="Password" required>
        </td>
    </tr>
    <tr>
        <td colspan="2">
            <button type="submit" id="submit">Login</button>
			<button type="reset" id="reset">Reset</button>
        </td>
    </tr>
    
    <tr>
    	
    	<td style="font-size: 65%" >
    		<a href="/admin/createnewuser/page" >Click here and Login as ADMIN to SignUp</a>
    	</td>
    
    </tr>
</table>

</form>
<h1 id="success" >${message }</h1>
   </div> 
</body>
</html>