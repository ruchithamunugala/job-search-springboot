<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit Job</title>
<link rel="stylesheet" type="text/css" href="/css/style.css">

<script src="/javascript/scriptjs.js"></script>
<style type="text/css">
body{
    background-image: url(/img/bim.jpeg);
    position: fixed;
    background-position: top 0px left 0px;
    background-size: 135px ;
    background-repeat: no-repeat;
    padding: 1px;
    background-color: violet;
    
    }
    
.form:form {
	position: fixed;
	font-size: 125%;
	left: 33.5%;
	top:100px;
	align-self: center;
	color:  rgb(0, 0, 0);
	background-color: white;
	padding: 15px 75px 40px 50px;
	text-shadow: rgb(3, 2, 2);  
	box-shadow: 15px 15px 10px black;  
	-webkit-transform: scale(1.1);
    transform: scale(1.1);        
    }
.form:form:hover:not(.active) {
	-webkit-transform: scale(1.15);
    transform: scale(1.15); 
	box-shadow: 25px 25px 60px black; 
	}
    
#submit{
    font-size: 100%;
    color: rgb(255, 255, 255);
    background-color: black;
    padding: 2.5px 5px;
    text-align: center;
    font-weight: bold;
    margin-left: 45px;
    width: 95px;
    box-shadow: 1.5px 1.5px 5px black;
    border-radius: 5px;
    }
#submit:hover:not(.active) {
	-webkit-transform: scale(1.1);
    transform: scale(1.1);
    background-color: black;
    border-radius: 10px;
    text-shadow:2.5px 2.5px 2.5px black;
    box-shadow: 5px 5px 10px black;
    
    
    }           
#submit:active {
    background-color: rgb(255, 255, 255);
   
    }

#reset{
    font-size: 100%;
    color: snow;
    background-color: black;
    padding: 2.5px 5px;
    text-align: center;
    font-weight: bold;
    margin-left: 2.0px;
    width: 95px;
    box-shadow: 1.5px 1.5px 5px black;
    border-radius: 5px;
    }
#reset:hover:not(.active) {
	-webkit-transform: scale(1.1);
    transform: scale(1.1);
    background-color: black;
    border-radius: 10px;
    text-shadow:1.5px 1.5px 2.5px black;
    box-shadow: 5px 5px 10px black;
    
    }
#reset:active{
    background-color: gray;
    
    }

form:form input{
    padding: 7px 10px;
    margin-top: 2.5px;
    width: 100%;
	}

label{
        padding: 2px 5px;
        color:black;
    }
    
#form:formheader{        
    font-size: 150%;
    padding-bottom: 20px;
    bottom: -10px;
    font-weight: bold ;
    color: rgb(0, 61, 102);
    text-align: center;
    align-content:center;
    }
span{
	text-align:center;
	color:white;
	position:fixed;top: 0px;
	left:0px;padding:10px 0px;
	background-color:white;
	font-weight: bolder;
	font-size: 200%;

	}

#heading{
	position: fixed;
	left: 38.5%;
	font-size: 200%;
	box-shadow: 2px 2px 10px black;
	background-color: snow;
	font-weight: bolder;
	padding: 10px 25px;
	border-radius: 10px;
	}
	
#success{
	text-align: center;
	color: gray;
	position: fixed;
	top :450px;left: 33%;
	font-weight: bolder;
	background-color: whitesmoke;
	border-radius: 10px;
}
#error{
	text-align: center;
	color: black;
	position: fixed;
	top :450px;left: 30%;
	background-color: whitesmoke;
	font-weight: bolder;
	border-radius: 10px;
}


</style>


</head>
<body>
<div>
 	<h1>Edit Job Details</h1>
 	
	<form:form method="POST" modelAttribute="jobs" commandName="jobs" class="form-horizontal" action="/editsave">
<table>
<tr>
    	<td>
            <label for="id">ID</label>
        </td>
        <td>
            <form:input type="text" path="id" id="id" class="form-control input-sm"/>
        </td>
    </tr>
    <tr>
    	<td>
            <label for="Title">Title</label>
        </td>
        <td>
           <form:input type="text" path="title" id="title" class="form-control input-sm"/>
        </td>
    </tr>
    
    <tr>
    	<td>
            <label for="location">Location</label>
        </td>
        <td>
            <form:input type="text" path="location" id="location" class="form-control input-sm"/>
        </td>
    </tr>
    <tr>
        <td colspan="2">
            <button type="submit" id="submit">Save</button>
        </td>
    </tr>

</table>
    
	</form>		
					
	</form:form>
	</div>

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