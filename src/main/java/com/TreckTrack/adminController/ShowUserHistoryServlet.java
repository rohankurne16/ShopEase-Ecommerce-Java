package com.TreckTrack.adminController;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.TreckTrack.adminDAO.ShowAllDAO;
import com.TreckTrack.adminDAO.ShowUserHistoryDAO;
import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Trekker;

/**
 * Servlet implementation class ShowUserHistoryServlet
 */
@WebServlet("/ShowUserHistoryServlet")
public class ShowUserHistoryServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ShowUserHistoryServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        int user_id = Integer.parseInt(request.getParameter("trekker_id"));
        
        try {
            // Get user details
            ShowAllDAO userDao = new ShowAllDAO();
            Trekker user = userDao.getUserById(user_id);

          

           
            ShowUserHistoryDAO shg = new ShowUserHistoryDAO();
            ArrayList<Order> orders = shg.showhistory(user_id);

          
            request.setAttribute("user", user);
            request.setAttribute("orderList", orders);

            // Forward to JSP
            request.getRequestDispatcher("ShowUserInfo.jsp").forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database Error");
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
