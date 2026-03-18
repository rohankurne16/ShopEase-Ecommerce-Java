package com.TreckTrack.adminController;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.TreckTrack.adminDAO.ShowAllProductsDAO;
import com.TreckTrack.bin.Product;

@WebServlet("/ShowAllProductsServlet")
public class ShowAllProductsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public ShowAllProductsServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ShowAllProductsDAO spd = new ShowAllProductsDAO();
        HttpSession session = request.getSession();

        try {
            //all produtcs
            ArrayList<Product> allProducts = spd.showallproducts();

            //new hasmap filled with all products al
            Map<String, ArrayList<Product>> productsByCategory = new HashMap<>();
            
            
            for (Product p : allProducts) {
            	
            	//product category put in string category
                String category = p.getCategory();

                //if beauty contains category beauty
                if (productsByCategory.containsKey(category)) {
                	
                	//that item is added to map
                    productsByCategory.get(category).add(p);
                    
                } else {
                    // Create a new list for this category
                    ArrayList<Product> list = new ArrayList<>();
                    list.add(p);
                    productsByCategory.put(category, list);
                }
            }

          
            session.setAttribute("productsByCategory", productsByCategory);
            session.setAttribute("allProducts", allProducts);

          
            request.getRequestDispatcher("ShowAllProducts.jsp").forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
