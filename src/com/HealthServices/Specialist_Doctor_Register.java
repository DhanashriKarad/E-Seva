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
 * Servlet implementation class Specialist_Doctor_Register
 */
public class Specialist_Doctor_Register extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Specialist_Doctor_Register() {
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
		
		String username=request.getParameter("username");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		String mobile=request.getParameter("mobile");
		String city=request.getParameter("city");
		String specialization=request.getParameter("specialization");
		String diseasetreat=request.getParameter("diseasetreat");
		
		String status="Disapproved";
		Connection con=DbConnection.connect(); 
		try {
			PreparedStatement pstmt=con.prepareStatement("insert into doctor values (?,?,?,?,?,?,?,?,?)");
			pstmt.setInt(1, id);
			pstmt.setString(2, username);
			pstmt.setString(3, email);
			pstmt.setString(4, mobile);
			pstmt.setString(5, password);
			pstmt.setString(6, city);
			pstmt.setString(7, specialization);
			pstmt.setString(8,diseasetreat);
			pstmt.setString(9,status);
			
			
			int i=pstmt.executeUpdate();
				if(i>0)
				{
					response.sendRedirect("Specialist_Doctor_Login.html");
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
