package com.TreckTrack.Servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.TreckTrack.Dao.AddToCartDAO;
import com.TreckTrack.bin.Trekker;

/**
 * Servlet implementation class AddCartServlet
 */
@WebServlet("/AddCartServlet")
public class AddCartServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AddCartServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
		
		
	
		
		
	//	response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    HttpSession session = request.getSession();
	    Trekker r = (Trekker) session.getAttribute("loggeduser");

	    if (r != null) {
	        try {
	            int variantId = Integer.parseInt(request.getParameter("variantId"));
	            int productId = Integer.parseInt(request.getParameter("productId"));
	            String size = request.getParameter("size");
	            String color = request.getParameter("color");

	            AddToCartDAO ac = new AddToCartDAO();

	            // Check if this variant for this user already exists in cart
	            boolean exists = ac.check(variantId, r.getId());

	            if (!exists) {
	                // Pass size and color to DAO as well
	                ac.addToCart(variantId, r.getId(), size, color);
	            }

	            int count = ac.count(r.getId());
	            session.setAttribute("count", count);

	            response.sendRedirect("ShowCartServlet");

	        } catch (ClassNotFoundException | SQLException e) {
	            e.printStackTrace();
	        }
	    } else {
	        response.sendRedirect("LoginPage.jsp");
	    }
	}


}
