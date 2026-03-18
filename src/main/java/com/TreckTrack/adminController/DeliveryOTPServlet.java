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

import com.TreckTrack.Dao.ForgotPasswordDAO;
import com.TreckTrack.Dao.InsertOrderDAO;
import com.TreckTrack.bin.Product;
import com.TrekcTreckUtil.EmailUtil;
import com.mysql.cj.Session;

/**
 * Servlet implementation class DeliveryOTPServlet
 */
@WebServlet("/DeliveryOTPServlet")
public class DeliveryOTPServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        int orderId = Integer.parseInt(request.getParameter("orderId")); 

        InsertOrderDAO id = new InsertOrderDAO();
        
        String email = null;

        try {
            email = id.getEmailByOrderId(orderId); 
        } catch (Exception e) {
            e.printStackTrace();
        }

        

       ForgotPasswordDAO fd = new ForgotPasswordDAO();
       
       String name = null;
	try {
		name = fd.check(email);
	} catch (ClassNotFoundException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	} catch (SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	
	 HttpSession session = request.getSession(false);
        
	
			
			String prodname = request.getParameter("prodname");    
			
			
			session.setAttribute("prodname", prodname);
      
		String deliveryOtp = EmailUtil.sendDeliveryOTP(email, name, orderId, prodname);
		
        
     
      
      session.setAttribute("orderId", orderId);
      
      session.setAttribute("deliveryOtp", deliveryOtp);
      
        response.sendRedirect("VerifyDel_otp.jsp?orderId=" + orderId);
		}
    
}