package com.TreckTrack.Servlet;

import java.io.IOException;
import com.TreckTrack.Dao.AddToCartDAO;

import java.sql.Date;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.TreckTrack.Dao.InsertOrderDAO;
import com.TreckTrack.Dao.RemoveCartDAO;
import com.TreckTrack.Dao.StockValueDAO;
import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Product;
import com.TreckTrack.bin.Trekker;
import com.TrekcTreckUtil.EmailUtil;

/**
 * Servlet implementation class PlaceOrderServlet
 */
@WebServlet("/PlaceOrderServlet")

public class PlaceOrderServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        Trekker loggeduser = (Trekker) session.getAttribute("loggeduser");
        if (loggeduser == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        AddToCartDAO cartDAO = new AddToCartDAO();
        ArrayList<Product> cart = null;
		try {
			cart = cartDAO.add(loggeduser.getId());
		} catch (ClassNotFoundException e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
		} catch (SQLException e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
		}

		if (cart == null || cart.isEmpty()) {
		    response.sendRedirect("OrderFailure.jsp");
		    return;
		}


      
        Double totalAmount = (Double)session.getAttribute("total");
        
        if (totalAmount == null) totalAmount = 0.0;

        Order o = new Order();
        o.setUserId(loggeduser.getId());
        o.setFullName(request.getParameter("shipping_name"));
        o.setEmail(request.getParameter("shipping_email"));
        o.setContact(request.getParameter("shipping_contact"));
        o.setAddress(request.getParameter("shipping_address"));
        o.setCity(request.getParameter("shipping_city"));
        o.setState(request.getParameter("shipping_state"));
        o.setCountry(request.getParameter("shipping_country"));
        o.setZipCode(request.getParameter("shipping_pincode"));
        o.setPaymentMethod(request.getParameter("payment_method"));
        o.setTotalAmount(totalAmount);
        o.setProducts(cart);
        o.setStatus("Pending");
        o.setOrderDate(new Date(System.currentTimeMillis()));
       

        InsertOrderDAO dao = new InsertOrderDAO();
        
        StockValueDAO svd = new StockValueDAO();

        try {
            int orderId = dao.add(o);

            if (orderId <= 0) {
                response.sendRedirect("OrderFailure.jsp");
                return;
            }

          
            new RemoveCartDAO().clearall(loggeduser.getId());

            session.removeAttribute("cart");
            session.removeAttribute("subtotal");
            session.removeAttribute("tax");
            session.removeAttribute("total");

            session.setAttribute("orderId", orderId);

            ArrayList<Product> ar = o.getProducts();

        
         for (Product p : ar) {
             EmailUtil.sendOrderConfirmationEmail(
                 o.getEmail(),
                 o.getFullName(),
                 p.getName(),
                 o.getOrderDate(),
                 o.getTotalAmount(),
                 
                 o.getAddress(),
                 o.getPaymentMethod()
             );
         }

         
         svd.placeOrderStock(orderId);
        
        
         response.sendRedirect("OrderSuccess.jsp");
        
        
    
        
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("OrderFailure.jsp");
    	}
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("Checkout.jsp");
    }
}
