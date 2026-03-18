package com.TreckTrack.adminController;

import java.io.File
;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
import javax.servlet.http.Part;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.TreckTrack.adminDAO.AddProductDAO;
import com.TreckTrack.bin.Product;

/**
 * Servlet implementation class AddProductServlet
 */
@WebServlet("/AddProductServlet")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 5,
    maxRequestSize = 1024 * 1024 * 10
)
public class AddProductServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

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


	    
	   
	    
	    String desc = request.getParameter("description");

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

	    Product p1 = new Product();
	    p1.setName(name);
	    p1.setCategory(category);
	    p1.setPrice(price);

	    p1.setDescription(desc);
	    p1.setImage(fileName);

	    try {
	      boolean st =   new AddProductDAO().addprod(p1);
	      
	      if(st) {
	    	  response.sendRedirect("ShowAllProductsServlet");
	      }
	        
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}

}
