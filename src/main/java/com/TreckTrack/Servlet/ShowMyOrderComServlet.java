package com.TreckTrack.Servlet;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.TreckTrack.Dao.ShowMyOrderDAO;
import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Trekker;


@WebServlet("/ShowOrderServlet")
public class ShowMyOrderComServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	
    	 Order o = new Order();

    	 HttpSession session = request.getSession(false);

	       Trekker t =  (Trekker)session.getAttribute("loggeduser");
	       
	       int userId = t.getId(); 
        
              
        	   ShowMyOrderDAO dao = new ShowMyOrderDAO();
        	   
        	   try {
        	
        		   
        		   
        		   ArrayList<Order> orders = dao.showmydel(userId);
            
        		   session.setAttribute("showorder", orders);

        		   request.getRequestDispatcher("ShowOrder.jsp").forward(request, response);
        	   } catch (ClassNotFoundException | SQLException e) {
        		   e.printStackTrace();
        	   }
           
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
