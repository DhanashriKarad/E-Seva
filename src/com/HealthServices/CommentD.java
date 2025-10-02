package com.HealthServices;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.DbConnection.*;
import java.sql.*;
import com.HealthServices.*;
/**
 * Servlet implementation class CommentD
 */
public class CommentD extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public CommentD() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		
		String pid=request.getParameter("id");	
		if(pid!=null)
		{
			
			int id=Integer.parseInt(request.getParameter("id"));	
Connection con=DbConnection.connect(); 
		try {
		
		PreparedStatement pstmt1=con.prepareStatement("select * from patient_details where p_id=?");
		pstmt1.setInt(1,id);
		System.out.println("id : "+id);
		
		
		ResultSet rs=pstmt1.executeQuery();
		String name=null;
		while(rs.next())
		{
			name=rs.getString(2);
		}

		String comment=request.getParameter("msg");
		String email = GetSetDoctor.getEmail();
		System.out.println("email : "+email);
		System.out.println("name : "+name);
		System.out.println("comment : "+comment);
		
		int p_id=0;
			PreparedStatement pstmt=con.prepareStatement("insert into add_comment values (?,?,?,?)");
			pstmt.setInt(1, p_id);
			pstmt.setString(2, name);
			pstmt.setString(3, comment);
			pstmt.setString(4, email);
		
			
			
			int i=pstmt.executeUpdate();
				if(i>0)
				{
					response.sendRedirect("viewPatients.jsp");
					//System.out.println("User Added Succesfully!!");
				}
				else
				{
					response.sendRedirect("comment.jsp");
				}
		
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		}
doGet(request, response);
	}
	
}