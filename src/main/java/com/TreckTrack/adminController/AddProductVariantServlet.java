package com.TreckTrack.adminController;

import com.TreckTrack.adminDAO.ProductVariantDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/AddProductVariantServlet")
@MultipartConfig
public class AddProductVariantServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
        	
            int productId = Integer.parseInt(request.getParameter("productId"));
            String size = request.getParameter("size");
            String color = request.getParameter("color");
            double price = Double.parseDouble(request.getParameter("price"));
            int stock = Integer.parseInt(request.getParameter("stock"));

            List<String> imageUrls = new ArrayList<>();

            for (int i = 1; i <= 4; i++) {
                Part imagePart = request.getPart("image" + i);
                if (imagePart != null && imagePart.getSize() > 0) {
                    String header = imagePart.getHeader("content-disposition");
                    String fileName = header.substring(
                            header.indexOf("filename=\"") + 10,
                            header.length() - 1
                    );
                    String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
                    File uploadDir = new File(uploadPath);
                    if (!uploadDir.exists()) uploadDir.mkdir();
                    imagePart.write(uploadPath + File.separator + fileName);
                    imageUrls.add("images/" + fileName);
                }
            }

            if (imageUrls.size() < 4) {
                response.sendRedirect("AddDetails.jsp?error=min4images");
                return;
            }

            ProductVariantDAO dao = new ProductVariantDAO();

           

            int variantId = dao.insertVariant(productId, size, color, price, stock);
            dao.insertVariantImages(variantId, imageUrls);

            response.sendRedirect("AddDetails.jsp?success=true");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("AddDetails.jsp?error=true");
        }
    }
}
