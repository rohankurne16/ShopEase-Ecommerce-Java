package com.TreckTrack.Servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.TreckTrack.Dao.WishlistDAO;
import com.TreckTrack.bin.Trekker;

/**
 * Servlet implementation class WishlistServlet
 */
@WebServlet("/WishlistServlet")
public class WishlistServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public WishlistServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
			
		
		
		
		
		//response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		HttpSession session = request.getSession(false);
		Trekker r = (Trekker)session.getAttribute("loggeduser");
		
		if(r == null) {
			response.sendRedirect("Login.jsp");
		}
		
		else {
			
			int uid = r.getId();
			int id = Integer.parseInt(request.getParameter("id"));
			
			WishlistDAO w = new WishlistDAO();
			
					try {
						boolean e =  w.insert(uid ,id);
						
						if(e) {
						    response.sendRedirect("ShowwishlistServlet"); 
						}
						else {
							request.setAttribute("error", "already added to the wishlist..");
							request.getRequestDispatcher("ShowwishlistServlet").forward(request, response);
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

}
