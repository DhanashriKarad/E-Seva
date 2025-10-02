package com.HealthServices;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.DbConnection.DbConnection;

/**
 * Servlet implementation class Specialist_AddByAdmin
 */
public class Specialist_AddByAdmin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Specialist_AddByAdmin() {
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
		
          int id=0;
		
		String username=request.getParameter("uname");
		String email=request.getParameter("uemail");
		String password=request.getParameter("upassword");
		String mobile=request.getParameter("umobile");
		String city=request.getParameter("ucity");
		String specialization=request.getParameter("specialization");
		String diseasetreat=request.getParameter("dieseasetreat");
		System.out.println("servlet excecuted !!!");
	
		try {
			Connection con=DbConnection.connect(); 
			PreparedStatement pstmt=con.prepareStatement("insert into  doctor_approved values (?,?,?,?,?,?,?,?)");
			pstmt.setInt(1, id);
			pstmt.setString(2, username);
			pstmt.setString(3, email);
			pstmt.setString(4, mobile);
			pstmt.setString(5, password);	
			pstmt.setString(6, city);
			pstmt.setString(7, specialization);
			pstmt.setString(8, diseasetreat);
			
			int i=pstmt.executeUpdate();
				if(i>0)
				{
					response.sendRedirect("admin.html");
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
		doGet(request, response);
	}

}
