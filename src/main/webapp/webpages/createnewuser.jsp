<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Sign Up Page</title>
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
    
.form {
	position: fixed;
	font-size: 100%;
	left: 33.5%;
	top:150px;
	align-self: center;
	color:  rgb(0, 0, 0);
	background-color: white;
	padding: 15px 75px 40px 50px;
	text-shadow: rgb(3, 2, 2);  
	box-shadow: 15px 15px 10px black;  
	-webkit-transform: scale(1.1);
    transform: scale(1.1);        
    }
.form:hover:not(.active) {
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

form input{
    padding: 7px 10px;
    margin-top: 2.5px;
    width: 100%;
	}

label{
        padding: 2px 5px;
    }
    
#formheader{        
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
	position:fixed;
	top: 0px;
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
<h1 align="center" id="heading" >Job Search Application</h1>
<h1 id="error" >${error }</h1>
<form class="form" action="/admin/createnewuser/1" method="post">

<table>
    <tr><td colspan="2" id="formheader"> Create SignUp Form</td></tr>
    <tr>
    	<td>
            <label for="userName">UserName</label>
        </td>
        <td>
           <input type="text" name="userName" placeholder="UserName" required>
        </td>
    </tr>
    
    <tr>
    	<td>
            <label for="password">Password</label>
        </td>
        <td>
            <input type="password" name="password" placeholder="Password" required>
        </td>
    </tr>
        
    <tr>
        <td>
           <select style="display : none ;" style="padding:1px 5px;" name="active" required >
        
                <option value=1>--Select Role--</option>
                <option value=0>False</option>
            </select>
        </td>
    </tr>
         
    <tr>
        <td>
            <label for="roles">Roles</label>
        </td>
        <td>
            <select style="padding:1px 5px;" name="roles" required >
        
                <option value="">--Select Role--</option>
                <option value="ROLE_ADMIN">ROLE_ADMIN</option>
                <option value="ROLE_USER">ROLE_USER</option>
            </select>
        </td>
    </tr>
   
    <tr>
        <td colspan="2">
            <button type="submit" id="submit">Register</button>
			<button type="reset" id="reset">Reset</button>
        </td>
    </tr>
</table>

</form>

</body>
</html>