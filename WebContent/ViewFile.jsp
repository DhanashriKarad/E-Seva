<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.DbConnection.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>File List</title>
</head>
<body>

    <h2>PDF File List</h2>

    <table border="1">
        <tr>
            <th>ID</th>
            <th>File Name</th>
            <th>Action</th>
        </tr>

        <%
            
       
	  	try
	  	{
	  		Connection con = DbConnection.connect();
	  		PreparedStatement ps = con.prepareStatement("select * from prescription_table");
	  		ResultSet rs = ps.executeQuery();
	  		while(rs.next())
	  		{
	  		%>
	  			<tr>
			      <th scope="row"><%=rs.getInt(1)%></th>
			      <td><%=rs.getString(5)%></td>
			      
			      
			   
			    <td><a href="FileDownloadServlet?id=<%=rs.getInt(1)%>">Download</a></td>
			    </tr>
			<%
	  		}
	  	}
	  	catch(Exception e)
	  	{
	  		e.printStackTrace();
	  	}
	  %>
	  
      </tbody>
    </table>
</body>
</html>