<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.DbConnection.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
int id=0;

String name=request.getParameter("name");
String email=request.getParameter("email");
String address=request.getParameter("address");
int age=Integer.parseInt(request.getParameter("age"));
String mobile=request.getParameter("number");
String gender=request.getParameter("gender");
String symptom1=request.getParameter("symptom1");
String symptom2=request.getParameter("symptom2");
String symptom3=request.getParameter("symptom3");
String value="";
Connection con=DbConnection.connect(); 


try {
	PreparedStatement pstmt=con.prepareStatement("insert into patient_details values (?,?,?,?,?,?,?,?,?,?,?)");
	pstmt.setInt(1, id);
	pstmt.setString(2, name);
	pstmt.setString(3, email);
	pstmt.setInt(4, age);
	pstmt.setString(5, gender);
	pstmt.setString(6, address);
	pstmt.setString(7, mobile);
	pstmt.setString(8, symptom1);
	pstmt.setString(9, symptom2);
	pstmt.setString(10, symptom3);
	pstmt.setString(11, value);
	
			          	
   	
	
	
	
	int i=pstmt.executeUpdate();
	
	PreparedStatement pstmt1=con.prepareStatement("select *from disease where d_symptom1=? and d_symptom2=? or d_symptom3=?");
	pstmt1.setString(1,symptom1);
	pstmt1.setString(2,symptom2);
	pstmt1.setString(3,symptom3);
	ResultSet rs = pstmt1.executeQuery();
	
		String disease=null;
		String specialist=null;
		String s1=null;String s2=null;String s3=null;
		
	while(rs.next())
	{
		specialist=rs.getString(5);
		disease=rs.getString(6);
		s1=rs.getString(2);
		s2=rs.getString(3);
		s3=rs.getString(4);
	}
	
	PreparedStatement pstmt3=con.prepareStatement("update patient_details set Specialist_Assigned=? where p_symptom1=? and p_symptom2=? or p_symptom3=? ");
	pstmt3.setString(1,specialist);
	
	pstmt3.setString(2,s1);
	pstmt3.setString(3,s2);
	pstmt3.setString(4,s3);
	 
	
	
	PreparedStatement pstmt2=con.prepareStatement("insert into viewalldetails values (?,?,?,?,?,?,?,?,?,?,?,?,?)");
	pstmt2.setInt(1, 0);
	pstmt2.setString(2, name);
	pstmt2.setString(3, email);
	pstmt2.setInt(4, age);
	pstmt2.setString(5, gender);
	pstmt2.setString(6, address);
	pstmt2.setString(7, mobile);
	pstmt2.setString(8, symptom1);
	pstmt2.setString(9, symptom2);
	pstmt2.setString(10, symptom3);
	pstmt2.setString(11,specialist);
	pstmt2.setString(12, " ");
	pstmt2.setString(13, " ");
	
	pstmt2.executeUpdate();
	
	
	int j=pstmt3.executeUpdate();
	 if(j>0)
		{
			response.sendRedirect("AarogyaVibhag_Dashboard.html");
			//System.out.println("User Added Succesfully!!");
		}
		else
		{
			response.sendRedirect("patient_registration.html");
		}
	
} catch (SQLException e) {
	// TODO Auto-generated catch block
	e.printStackTrace();
}	 %>
</body>
</html>