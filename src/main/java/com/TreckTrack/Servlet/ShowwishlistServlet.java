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

import com.TreckTrack.Dao.WishlistDAO;
import com.TreckTrack.bin.Product;
import com.TreckTrack.bin.Trekker;

/**
 * Servlet implementation class ShowwishlistServlet
 */
@WebServlet("/ShowwishlistServlet")
public class ShowwishlistServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ShowwishlistServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub

		HttpSession session = request.getSession(false);
		Trekker user = (Trekker)session.getAttribute("loggeduser");
		int userId = user.getId();
		
		if (session == null || session.getAttribute("loggeduser") == null) {
		    response.sendRedirect("Login.jsp");
		    return;
		}
		
		WishlistDAO wd = new WishlistDAO();
		try {
			
			
			ArrayList<Product> arr =  wd.show(userId);
			
			
			request.setAttribute("wish", arr);
			
			request.getRequestDispatcher("wishlist.jsp").forward(request, response);
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		//response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

}
