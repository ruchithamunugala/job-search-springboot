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
color:white;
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
padding:14px 50px;
}

li a{
display:block;
padding:14px 50px;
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

<meta charset="ISO-8859-1">

<title>Job Details</title>
<script src="/javascript/scriptjs.js"></script>
</head>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%> 
<body>
<div class="header">
	<div class="title">Job Search Application</div>
	<div class="container">
		<ul>
			<li><a href="/login">Login</a></li>
			<li><a href="/admin/jobs">Admin</a></li>
			<li><a href="/admin/addjobs">Add Jobs</a></li>
			<li><button onclick="openLogout()" id="logout">Logout</button></li>
		</ul>
	</div>
</div>


<table  border="1" id="table" >

<thead>
<tr><th>ID</th><th>Title</th><th>Location</th><th>Actions</th>
</tr>
</thead>

<tbody>
<c:forEach items="${jobs}" var="j">  
<tr id="hover"><td style="padding: 0px 20px;">${j.getId()}</td> <td style="padding: 0px 20px;">${j.getTitle() }</td>
<td>${j.getLocation() }</td> 
<td><a href="/edit/${j.id}">Edit</a>&nbsp;&nbsp;&nbsp;&nbsp;
   <a href="/delete/${j.id}">Delete</a></td>
</tr>  
</c:forEach>  
</tbody>

 </table>
 
 <div  id="logoutform" 
	style="position: fixed;
	display: none;padding: 25px;
    background-color: whitesmoke;
    right:10%;top: 1px;
    border: 2px solid black;
    border-radius: 15px; ">
    <form action="/logout">
       
        <table >
        <tbody>
            <tr>
                <td style="color: black;font-weight: bolder;font-size: 25px;padding-bottom: 10px;">
                    Do you want to Logout?
                </td>
            </tr> 
            <tr>
            	
                <td  colspan="2" align="center">
                    <input type="submit" value="Logout" id="submit">
                    <input type="button" value="Cancel" id="reset"  onclick="closeLogout()" >
                </td>
                
               
            </tr>
        </tbody>
        </table>
    </form>
</div>
</body>
</html>