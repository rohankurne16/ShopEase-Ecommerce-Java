package com.TreckTrack.adminController;

import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.TreckTrack.adminDAO.UpdateProductDAO;
import com.TreckTrack.bin.Order;
import com.TreckTrack.bin.Product;

/**
 * Servlet implementation class UpdateProductServlet
 */
@WebServlet("/UpdateProductServlet")
@MultipartConfig
public class UpdateProductServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateProductServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		 String pidStr = request.getParameter("product_id");
	        if (pidStr == null) {
	            response.sendError(400, "Product ID missing");
	            return;
	        }
				
	        int prodid = Integer.parseInt(pidStr);
	        
	        UpdateProductDAO upd = new UpdateProductDAO();
			
			try {
				
				
				
				HttpSession session = request.getSession();
				Product p = upd.update(prodid);
				request.setAttribute("product", p);
				request.getRequestDispatcher("UpdateProduct.jsp").forward(request, response);

				
			} catch (ClassNotFoundException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
				
		  String pidStr = request.getParameter("product_id");
	        if (pidStr == null) {
	            response.sendError(400, "Product ID missing");
	            return;
	        }
				
	        int prodid = Integer.parseInt(pidStr);
		 
	
		String name = request.getParameter("name");
		String category = request.getParameter("category");
		
		
		double price = 0.0;
			String priceStr = request.getParameter("price");
			if (priceStr != null && !priceStr.isEmpty()) {
			    try {
			        price = Double.parseDouble(priceStr);
			    } catch (NumberFormatException e) {
			        e.printStackTrace(); // optional: log error
			        price = 0.0; // default value if parsing fails
			    }
			}

		
		
		
		String desc = request.getParameter("desc").trim();

		
		Part imagePart = request.getPart("image");

		 
		 
		 String header = imagePart.getHeader("content-disposition");
	   	    String fileName = header.substring(
	   	            header.indexOf("filename=\"") + 10,
	   	            header.length() - 1
	   	    );
	   	    
	   	    
		 
		 String uploadPath = getServletContext().getRealPath("") + "images";
	   	    File uploadDir = new File(uploadPath);
	   	    if (!uploadDir.exists()) uploadDir.mkdir();

	   	    imagePart.write(uploadPath + File.separator + fileName);
	   	    
	   	    
		
		Product p = new Product();
		
		p.setId(prodid);
		p.setName(name);
		p.setCategory(category);
		p.setPrice(price);
		
		p.setDescription(desc);
		p.setImage(fileName);
	
		UpdateProductDAO ud = new UpdateProductDAO();
		
		try {
			
			
		boolean st = 	ud.edit(p);
		
		if(st) {
			response.sendRedirect("ShowAllProductsServlet");
		}
			
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
		
			}

}
