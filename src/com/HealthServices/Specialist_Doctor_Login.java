package com.HealthServices;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.DbConnection.DbConnection;

/**
 * Servlet implementation class Specialist_Doctor_Login
 */
public class Specialist_Doctor_Login extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Specialist_Doctor_Login() {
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
		
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		
		
		try {
			Connection con=DbConnection.connect();
			PreparedStatement pstmt=con.prepareStatement("select * from doctor_approved where d_email=? and d_password=? ");
			pstmt.setString(1, email);
			pstmt.setString(2, password);
			
			GetSetDoctor.setEmail(email);
			ResultSet rs= pstmt.executeQuery();
			

			int result=0;
			
			while(rs.next())
			{
				result=1;
			}
			
			if(result==1)
			{
				response.sendRedirect("Doctor_Dashboard.html");
			}
			else
			{
				response.sendRedirect("Specialist_Doctor_Login.html");
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		doGet(request, response);
	}

}
