<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.* " %>
<%@ page import="com.DbConnection.DbConnection " %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Delete</title>
</head>
<body>
		
	<% 
		 Connection con=DbConnection.connect(); 
	 int id=Integer.parseInt(request.getParameter("id"));
	 try {
		
		    PreparedStatement pstmt2=con.prepareStatement("delete from patient_details where p_id=?");
		    pstmt2.setInt(1, id);
		    int i =pstmt2.executeUpdate();	
		    	if(i>0)
		    	{
		    		response.sendRedirect("viewPatientsforDelete.jsp");
		    	}
		    	

			    PreparedStatement pstmt3=con.prepareStatement("delete from patient_details where p_id=?");
			    pstmt2.setInt(1, id);
	   }catch(Exception e)
		{
				   e.printStackTrace();
		}
	%>


</body>
</html>