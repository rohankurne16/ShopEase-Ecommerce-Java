package com.TreckTrack.Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.TreckTrack.Dao.ShowDetailsDAO;
import com.TreckTrack.bin.Product;
import com.TreckTrack.bin.Product_Variant;
import com.TreckTrack.bin.Product_images;

@WebServlet("/ShowDetailServlet")
public class ShowDetailServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int pid = Integer.parseInt(request.getParameter("pid"));

        ShowDetailsDAO dao = new ShowDetailsDAO();
        Product product = null;
        List<Product_images> images = null;

        try {
          
            product = dao.showdetails(pid);
            
           for(Product_Variant pi : product.getVariants()) {
        	   
        	  int vid =  pi.getVariantId();
        	   
        	  List<Product_images> imgs = dao.getProductImages(vid);
              pi.setImages(imgs);
            
           
           
           }

        } catch (Exception e) {
            e.printStackTrace();
        }

       
        request.setAttribute("productDetails", product);
       

        request.getRequestDispatcher("Details.jsp")
               .forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
