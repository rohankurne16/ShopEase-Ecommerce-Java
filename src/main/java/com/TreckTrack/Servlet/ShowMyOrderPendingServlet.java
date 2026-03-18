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

import com.TreckTrack.Dao.ShowMyOrderDAO;
import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Trekker;

/**
 * Servlet implementation class ShowMyOrderPendingServlet
 */
@WebServlet("/ShowMyOrderPendingServlet")
public class ShowMyOrderPendingServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ShowMyOrderPendingServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		Order o = new Order();
		 
		 HttpSession session = request.getSession(false);

	       Trekker t =  (Trekker)session.getAttribute("loggeduser");
	       
	       int userId = t.getId(); 
	        
	              
	        	   ShowMyOrderDAO dao = new ShowMyOrderDAO();
	        	   
	        	   try {
	        	
	        		   
	        		   
	        		   ArrayList <Order> orders = dao.showmypendingorders(userId);
	            
	        		 
	            
	        		   session.setAttribute("showpenorder", orders);

	        		   request.getRequestDispatcher("ShowPendingOrders.jsp").forward(request, response);
	        	   } catch (ClassNotFoundException | SQLException e) {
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
