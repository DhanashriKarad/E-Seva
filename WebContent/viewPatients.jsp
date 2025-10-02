<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
 <%@ page import="com.DbConnection.*" %>   
<%@ page import="java.sql.*" %>
<%@ page import="com.HealthServices.*" %>
<html>
<head>
<style>
*{
    box-sizing: border-box;
    -webkit-box-sizing: border-box;
    -moz-box-sizing: border-box;
}
body{
    font-family: Helvetica;
    -webkit-font-smoothing: antialiased;
    background: rgba( 71, 147, 227, 1);
}
h1{
    text-align: center;
    font-size: 18px;
    text-transform: uppercase;
    letter-spacing: 1px;
    color: white;
    padding: 30px 0;
}
.back{
        color: aliceblue;
        background-color:  rgb(18, 180, 180);
        border-radius:5px;
        width:80px;
        margin-left:10px;
         margin-bottom:10px;
        height:35px;
        border:none;
    }

/* Table Styles */

.table-wrapper{
    margin: 15px 30px 70px;
    box-shadow: 0px 35px 50px rgba( 0, 0, 0, 0.2 );
}

.fl-table {
    border-radius: 5px;
    font-size: 12px;
    font-weight: normal;
    border: none;
    border-collapse: collapse;
    width: 100%;
    max-width: 100%;
    white-space: nowrap;
    background-color: white;
}

.fl-table td, .fl-table th {
    text-align: left;
    padding: 8px;
}

.fl-table td {
    border-right: 1px solid #f8f8f8;
    font-size: 12px;
}

.fl-table thead th {
    color: #ffffff;
    background: #4FC3A1;
}


.fl-table thead th:nth-child(odd) {
    color: #ffffff;
    background: #324960;
}

.fl-table tr:nth-child(even) {
    background: #F8F8F8;
}

/* Responsive */

@media (max-width: 767px) {
    .fl-table {
        display: block;
        width: 100%;
    }
    .table-wrapper:before{
        content: "Scroll horizontally >";
        display: block;
        text-align: right;
        font-size: 11px;
        color: white;
        padding: 0 0 10px;
    }
    .fl-table thead, .fl-table tbody, .fl-table thead th {
        display: block;
    }
    .fl-table thead th:last-child{
        border-bottom: none;
    }
    .fl-table thead {
        float: left;
    }
    .fl-table tbody {
        width: auto;
        position: relative;
        overflow-x: auto;
    }
    .fl-table td, .fl-table th {
        padding: 20px .625em .625em .625em;
        height: 60px;
        vertical-align: middle;
        box-sizing: border-box;
        overflow-x: hidden;
        overflow-y: auto;
        width: 120px;
        font-size: 13px;
        text-overflow: ellipsis;
    }
    .fl-table thead th {
        text-align: left;
        border-bottom: 1px solid #f7f7f9;
    }
    .fl-table tbody tr {
        display: table-cell;
    }
    .fl-table tbody tr:nth-child(odd) {
        background: none;
    }
    .fl-table tr:nth-child(even) {
        background: transparent;
    }
    .fl-table tr td:nth-child(odd) {
        background: #F8F8F8;
        border-right: 1px solid #E6E4E4;
    }
    .fl-table tr td:nth-child(even) {
        border-right: 1px solid #E6E4E4;
    }
    .fl-table tbody td {
        display: block;
        text-align: center;
    }
}
</style>
</head>

<body>
</body>

<h1>Patients Details</h1>
<div class="table-wrapper">
	<%
				Connection con=DbConnection.connect();
				try{
					String email=GetSetDoctor.getEmail();
					String specialization=null;
					PreparedStatement pstmt1=con.prepareStatement("select *from doctor_approved where d_email=? ");
					pstmt1.setString(1,email);
					ResultSet rs1=pstmt1.executeQuery(); 
					
					while(rs1.next())
					{
						specialization=rs1.getString(7);
					}
					
					
					
					
					PreparedStatement pstmt=con.prepareStatement("select *from patient_details where Specialist_Assigned=? ");
					pstmt.setString(1,specialization);
					ResultSet rs=pstmt.executeQuery(); 
	     %>
		    <table class="fl-table">
		        <thead>
		        <tr>
		            <th>Id</th>
		            <th>Patient Name</th>
		            <th>Patient Email</th>
		            <th>Age</th>
		            <th>Gender</th>
		            <th>Address</th>
		            <th>Mobile</th>
		            <th>Symptom1</th>
		            <th>Symptom2</th>
		            <th>Symptom3</th>
		            <th>Specialist Assigned</th>
		            <th>Add Comment</th>
		            <th>Add Prescription</th>
		        </tr>
		        </thead>
		        <tbody>
                <%	    
					while(rs.next())
					{	%>
					    
						<tr>
						<td ><%= rs.getInt(1) %></td>
						<td ><%= rs.getString(2) %></td>
						<td ><%= rs.getString(3) %></td>
						<td ><%= rs.getInt(4) %></td>
						<td ><%= rs.getString(5) %></td>
						<td ><%= rs.getString(6) %></td>
						<td ><%= rs.getString(7) %></td>
						<td ><%= rs.getString(8) %></td>
						<td ><%= rs.getString(9) %></td>
						<td ><%= rs.getString(10) %></td>
						<td ><%= rs.getString(11) %></td>
						<td><a href="add_comment.jsp?id=<%=rs.getInt(1)%>">Add Comment</a></td>
						<td><a href="add_prescription.jsp?id=<%=rs.getInt(1)%>">Add prescription</a></td>
	   		          	</tr>
	
				<%	}
				
				}catch(SQLException e)
				{
					
				}
		     %>	
              </tbody>
    </table>
</div>
<center>
<form action="Doctor_Dashboard.html">
		<button class="back">Back</button>
		</form>	
		 </center>
</html>