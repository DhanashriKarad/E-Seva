<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.DbConnection.DbConnection" %>
<%@ page import="com.HealthServices.*" %>
<%@ page import="java.io.*" %>
<%@ page import="javax.servlet.*" %>
<%@ page import="javax.servlet.http.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Comment</title>
<style>
   * {
      font-family: sans-serif;
   }
   body {
      background-image: url('./ITR/img.avif');
      background-repeat: no-repeat;
      background-attachment: fixed;
      background-size: cover;
   }
   .comment {
      background-color: rgba(177, 226, 210, 0.272);
      width: 410px;
      height: 500px;
      margin-left: 700px;
      margin-top: 40px;
      border: rgb(119, 217, 207) 2px solid;
      border-radius: 7%;
      padding-left: 60px;
   }
   .comment textarea {
      background-color: rgba(217, 239, 232, 0.272);
      width: 350px;
      height: 170px;
      margin-top: 50px;
      color: black;
   }
   .but {
      width: 180px;
      height: 28px;
      background-color: rgb(13, 97, 97);
      opacity: 1;
      transition: 0.3s;
      border: none;
      color: aliceblue;
      font-size: 15px;
   }
   .but:hover { opacity: 0.6 }
</style>
</head>

<body>
<div class="comment">
  <form  action="add_comment.jsp">
      <h1>Comment</h1>
      <div >
      <p>
      <input type="text" name="id" value=<%=request.getParameter("id") %> />
      </p>
    </div>
  
      <textarea name="com" placeholder="Add Comment"></textarea>
      <br><br>
 
      <center>
      <input type="submit"  class="but"> 
      </center>
 

<% 

String pid = request.getParameter("id");
		if(pid!=null)
		{
int id=Integer.parseInt(pid);

				String comment=request.getParameter("com");
				String email = GetSetDoctor.getEmail();
				
				
	Connection con=DbConnection.connect(); 
			try {
			
			PreparedStatement pstmt1=con.prepareStatement("select * from patient_details where p_id=?");
			pstmt1.setInt(1,id);
			
			System.out.println("id : "+id);
			
			
			ResultSet rs=pstmt1.executeQuery();
			
			
			String pemail=null;
			
			while(rs.next())
			{
				
				pemail=rs.getString(3);
				
			}
			

			
		
			
			
				PreparedStatement pstmt=con.prepareStatement("insert into add_comment values (?,?,?,?)");
				pstmt.setInt(1, 0);
				pstmt.setString(2, pemail);
				pstmt.setString(3, comment);
				pstmt.setString(4, email);
			
				
				
				int i=pstmt.executeUpdate();
					if(i>0)
					{
						response.sendRedirect("viewPatients.jsp");
					}
					else
					{
						response.sendRedirect("comment.jsp");
					}
			
					
					PreparedStatement pstmt5=con.prepareStatement("Update viewalldetails set comment=? where p_email=?");
					pstmt5.setString(1,  comment);
					pstmt5.setString(2, pemail);
					pstmt5.executeUpdate();
					
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
			
	
	%>
	</form>
	 </div>



 </body>
</html>

