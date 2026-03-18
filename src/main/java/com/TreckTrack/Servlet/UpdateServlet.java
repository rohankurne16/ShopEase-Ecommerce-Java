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

import com.TreckTrack.Dao.UpdateDAO;
import com.TreckTrack.bin.Trekker;

/**
 * Servlet implementation class UpdateServlet
 */
@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		int id = Integer.parseInt(request.getParameter("id"));
		
		UpdateDAO ud = new UpdateDAO();
		HttpSession session = request.getSession(false);
		Trekker te = (Trekker) session.getAttribute("loggeduser");
		request.setAttribute("user", te);





request.getRequestDispatcher("UpdateProfile.jsp").forward(request, response);
		
		
		//response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		HttpSession session = request.getSession(false);
		if (session == null) {
		    response.sendRedirect("Login.jsp");
		    return;
		}
		Trekker te = (Trekker) session.getAttribute("loggeduser");

		te.setName(request.getParameter("name"));
		te.setCity(request.getParameter("city"));
		te.setAddress(request.getParameter("address"));
		te.setContact(request.getParameter("contact"));
		te.setEmail(request.getParameter("email"));
		te.setPass(request.getParameter("pass"));
		
		
		String newImg = request.getParameter("img");
		
		
		if (newImg != null && !newImg.isEmpty()) {
		    te.setImg(newImg); // update image
		}
		     

		
		
		UpdateDAO ud = new UpdateDAO();
		try {
			
			
			boolean st = ud.edit(te);
			if(st) {
				response.sendRedirect("LoginPage.jsp");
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
