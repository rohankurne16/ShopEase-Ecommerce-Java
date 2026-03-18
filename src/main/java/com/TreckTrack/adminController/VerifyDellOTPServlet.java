package com.TreckTrack.adminController;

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
import com.TreckTrack.adminDAO.DailyRevenueDAO;
import com.TreckTrack.adminDAO.ShowAllOrdersDAO;
import com.TreckTrack.bin.Drevenue;
import com.TreckTrack.bin.Order;
import com.mysql.cj.Session;

/**
 * Servlet implementation class VerifyDellOTPServlet
 */
@WebServlet("/VerifyDellOTPServlet")
public class VerifyDellOTPServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public VerifyDellOTPServlet() {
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
		
		HttpSession session = request.getSession();
		
		String otp = request.getParameter("otp");
		
		String dellotp = (String) session.getAttribute("deliveryOtp");
		
		if (otp != null && dellotp != null && otp.equals(dellotp)){
			 
			 session.removeAttribute("deliveryOtp"); 
			 
			 session.setAttribute("dellotpVerified", true);
			 
			int orderId =  (int) session.getAttribute("orderId");
			 
			 
			ShowAllOrdersDAO se = new ShowAllOrdersDAO();
					
					try {
						
						se.updatestatus(orderId);
						
							ShowAllOrdersDAO sd = new ShowAllOrdersDAO();
							
							ArrayList<Order> revenue = sd.showallcompleted();

						    double totalRevenue = 0; 
						    for(Order o : revenue) {
						        totalRevenue += o.getTotalAmount(); 
						    }
						    
						    DailyRevenueDAO dr = new DailyRevenueDAO();
						    ArrayList<Drevenue> arrd = dr.dailyrevenue();
						    
						    session.setAttribute("dailyrevenue", arrd);

						   
						    session.setAttribute("totalRevenue", totalRevenue);


						
						  
						
						request.getRequestDispatcher("ShowAllOrder.jsp").forward(request, response);
						
						
						
						
					} catch (ClassNotFoundException e) {
						// TODO Auto-generated catch block
						e.printStackTrace();
					} catch (SQLException e) {
						// TODO Auto-generated catch block
						e.printStackTrace();
					}
			 
		 }
		 else {
			
		     request.setAttribute("error", "Invalid OTP. Please try again.");
		     
		     request.getRequestDispatcher("VerifyDel_otp.jsp").forward(request, response);
		        
		 }
		
		
		
		
		
	}

}
