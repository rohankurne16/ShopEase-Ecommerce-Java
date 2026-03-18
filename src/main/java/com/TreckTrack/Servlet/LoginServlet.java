package com.TreckTrack.Servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.TreckTrack.Dao.*;
import com.TreckTrack.bin.*;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet (HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        
        String pass = request.getParameter("password");

        LoginDAO ld = new LoginDAO();
        
        try {
        	
            Trekker user = ld.login(email, pass); 
            
            if(email.equals("admin@gmail.com") && pass.equals("admin")) {
            	response.sendRedirect("GetUserCount");
            }

            else if (user != null) {
                
                HttpSession session = request.getSession();
                
                session.setAttribute("loggeduser", user);
                
                session.setAttribute("email", user.getEmail());


                response.sendRedirect("LoginPage.jsp");

              
                
            } else {
                
            	request.setAttribute("error", "Invalid Login Credentials");
            	request.getRequestDispatcher("Login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }


	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
