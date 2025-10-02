<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.DbConnection.DbConnection" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Approved Doctor</title>
</head>
<body>
<%
//int id=Integer.parseInt(request.getParameter("id"));
		int id=Integer.parseInt(request.getParameter("id"));
		try {
			Connection con=DbConnection.connect();
			PreparedStatement pstmt=con.prepareStatement("delete  from doctor_approved where d_id=?  ");
			pstmt.setInt(1, id);
			
			int i=pstmt.executeUpdate();
			if(i>0)
			{
				
				//System.out.println("User Added Succesfully!!");
			}
		
			String status="Disapproved";
			PreparedStatement pstmt1=con.prepareStatement("update doctor set Status=? where d_id=?  ");
			pstmt1.setString(1,status);
			pstmt1.setInt(2,id);
			int j=pstmt1.executeUpdate();
				if(j>0)
				{
					response.sendRedirect("ViewTableDoctorbyAdmin.jsp");
				}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
%>
</body>
</html>