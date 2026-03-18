package com.TreckTrack.adminController;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import com.TreckTrack.adminDAO.AllOrderReportDAO;
import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Product;

/**
 * Servlet implementation class ExportOrdersCSV
 */
@WebServlet("/ExportOrdersCSV")
public class ExportOrdersCSV extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ExportOrdersCSV() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        AllOrderReportDAO rd = new AllOrderReportDAO();
        try {
            ArrayList<Order> orderreport = rd.report();
            
            if(orderreport != null && !orderreport.isEmpty()) {
                
            	
                
                response.setContentType("text/csv");
                response.setHeader("Content-Disposition", "attachment; filename=\"orders_report.csv\"");
                
                
                StringBuilder sb = new StringBuilder();
               
                sb.append("Order ID,Order Date,Total Amount,Shipping Address,Product Name,Product Image,Quantity,Status\n");

                for (Order o : orderreport) {
                    for (Product p : o.getProducts()) {
                        sb.append(o.getId()).append(",");
                        sb.append(o.getOrderDate()).append(",");
                        sb.append(o.getTotalAmount()).append(",");
                        sb.append("\"").append(o.getAddress()).append("\",");
                        sb.append("\"").append(p.getName()).append("\",");
                        sb.append(p.getImage()).append(",");
                        sb.append(p.getQuantity()).append(",");
                        sb.append(o.getStatus()).append("\n");
                    }
                }

                
               
                response.getWriter().write(sb.toString());
                response.getWriter().flush();
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error generating CSV");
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
