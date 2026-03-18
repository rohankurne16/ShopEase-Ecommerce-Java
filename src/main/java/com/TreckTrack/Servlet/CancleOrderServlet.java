package com.TreckTrack.Servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.TreckTrack.Dao.CancleOrderDAO;
import com.TreckTrack.Dao.StockValueDAO;
import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Trekker;

/**
 * Servlet implementation class CancleOrderServlet
 */
@WebServlet("/CancleOrderServlet")
public class CancleOrderServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        
        Trekker loggeduser = (Trekker) session.getAttribute("loggeduser");

        if (loggeduser == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        int user_id = loggeduser.getId();

        int order_id;
        try {
            order_id = Integer.parseInt(request.getParameter("orderId"));
        } catch (Exception e) {
            response.sendRedirect("OrderFailure.jsp");
            return;
        }

        CancleOrderDAO co = new CancleOrderDAO();
        StockValueDAO svd = new StockValueDAO();

        try {
            boolean cancelled = co.cancle(user_id, order_id);

            if (cancelled) {
            	svd.cancelOrderStock(order_id);
                response.sendRedirect("CancleOrder.jsp");
            } else {
                request.setAttribute("error", "Unable to cancel the order.");
                
                request.getRequestDispatcher("OrderFailure.jsp")
                       .forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("OrderFailure.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}


