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
import com.TreckTrack.adminDAO.ShowAllOrdersDAO;
import com.TreckTrack.bin.Order;

/**
 * Servlet implementation class ShowAllOrderServlet
 */
@WebServlet("/ShowAllOrderServlet")
public class ShowAllOrderServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ShowAllOrderServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		ShowAllOrdersDAO smd = new ShowAllOrdersDAO();
		
					 try {
						 
						ArrayList<Order> list = smd.showall();
						
						HttpSession session = request.getSession();
						
						session.setAttribute("allorder", list);

						
						request.getRequestDispatcher("ShowAllOrder.jsp").forward(request, response);
						
						
						
					} catch (ClassNotFoundException e) {
						// TODO Auto-generated catch block
						e.printStackTrace();
					} catch (SQLException e) {
						// TODO Auto-generated catch block
						e.printStackTrace();
					}
		
	//	response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
