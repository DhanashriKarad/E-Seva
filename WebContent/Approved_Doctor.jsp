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
			PreparedStatement pstmt=con.prepareStatement("select * from doctor where d_id=?  ");
			pstmt.setInt(1, id);
			
			ResultSet rs= pstmt.executeQuery();
			
			String username = null;
			String email = null;
			String mobile = null;
			String password = null;
			String city = null;
			String specialization = null;
			String diseasedtreat = null;
			while(rs.next())
			{
				 username=rs.getString(2);
				 email=rs.getString(3);
				 mobile=rs.getString(4);
				 password=rs.getString(5);
				 city=rs.getString(6);
				 specialization=rs.getString(7);
				 diseasedtreat=rs.getString(8);
			}
			
			String status="Approved";
			PreparedStatement pstmt1=con.prepareStatement("update doctor set Status=? where d_id=?  ");
			pstmt1.setString(1,status);
			pstmt1.setInt(2,id);
			int j=pstmt1.executeUpdate();
				if(j>0)
				{
					response.sendRedirect("ViewTableDoctorbyAdmin.jsp");
				}
			
			PreparedStatement pstmt2=con.prepareStatement("insert into doctor_approved values(?,?,?,?,?,?,?,?)");
			pstmt2.setInt(1, id);
			pstmt2.setString(2, username);
			pstmt2.setString(3, email);
			pstmt2.setString(5, password);
			pstmt2.setString(4, mobile);
			pstmt2.setString(6, city);
			pstmt2.setString(7, specialization);
			pstmt2.setString(8,diseasedtreat);
			
			int i=pstmt2.executeUpdate();
			if(i>0)
			{
				//response.sendRedirect("Specialist_Doctor_Login.html");
				//System.out.println("User Added Succesfully!!");
			}				
			else
			{
				response.sendRedirect("index.html");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
%>
</body>
</html>