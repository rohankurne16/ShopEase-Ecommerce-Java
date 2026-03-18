package com.TreckTrack.adminController;


import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.TreckTrack.Dao.InsertOrderDAO;
import com.TreckTrack.Dao.RegisterDAO;
import com.TreckTrack.adminDAO.AddProductDAO;

/**
 * Servlet implementation class GetUserCount
 */
@WebServlet("/GetUserCount")
public class GetUserCount extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public GetUserCount() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		RegisterDAO rd = new RegisterDAO();
						try {
							
							int count = rd.getcount();
							
							request.setAttribute("totalUsers", count);
							
						} catch (ClassNotFoundException e) {
							// TODO Auto-generated catch block
							e.printStackTrace();
						} catch (SQLException e) {
							// TODO Auto-generated catch block
							e.printStackTrace();
						}
		
		AddProductDAO ad = new AddProductDAO();
				try {
					int prodcount = ad.getproductcount();
					
					request.setAttribute("prodcount", prodcount);
				
					
				} catch (ClassNotFoundException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
			InsertOrderDAO io = new InsertOrderDAO();
					try {
						
					int ordercount = io.getordercount();
					
					request.setAttribute("ordercount", ordercount);
					
						
					} catch (ClassNotFoundException e) {
						// TODO Auto-generated catch block
						e.printStackTrace();
					} catch (SQLException e) {
						// TODO Auto-generated catch block
						e.printStackTrace();
					}
		
					
				try {
					
					int cancount = 	io.getcancledordercount();
					
					request.setAttribute("cancount", cancount);
					
					
					
				} catch (ClassNotFoundException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
				
				try {
					
					int delcount =  io.getdelivercount();
					
					request.setAttribute("delcount", delcount);
					request.getRequestDispatcher("Admin.jsp").forward(request, response);
					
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
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
