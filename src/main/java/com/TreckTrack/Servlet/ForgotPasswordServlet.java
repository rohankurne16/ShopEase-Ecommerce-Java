package com.TreckTrack.Servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.TreckTrack.Dao.ForgotPasswordDAO;
import com.TreckTrack.bin.Trekker;
import com.TrekcTreckUtil.EmailUtil;

/**
 * Servlet implementation class ForgotPasswordServlet
 */
@WebServlet("/ForgotPasswordServlet")
public class ForgotPasswordServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ForgotPasswordServlet() {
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
		
		String email = request.getParameter("email");
		
		 
		
		HttpSession session = (HttpSession)request.getSession();
		
		
		
	
		
		ForgotPasswordDAO fd = new ForgotPasswordDAO();
						try {
							
							String name =  fd.check(email);
							
							if(name != null) {
								
									
								String otp = EmailUtil.sendForgotPasswordOTP(email, name);
								
								 	session.setAttribute("otp", otp);
					                session.setAttribute("email", email);
					                session.setAttribute("name", name);
					                
					                response.sendRedirect("Verify_otp.jsp");
											
											
								
							}
							else {
								
								request.setAttribute("error", "Please enter the registered email");
								request.getRequestDispatcher("ForgotPassword.jsp").forward(request, response);
							}
							
							
						} catch (ClassNotFoundException e) {
							// TODO Auto-generated catch block
							e.printStackTrace();
						} catch (SQLException e) {
							// TODO Auto-generated catch block
							e.printStackTrace();
						}
		
		
	}

}
