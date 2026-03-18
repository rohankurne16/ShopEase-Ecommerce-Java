package com.TreckTrack.Servlet;

import java.io.File;
import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.TreckTrack.Dao.RegisterDAO;
import com.TreckTrack.bin.Trekker;
import com.TrekcTreckUtil.*;

@WebServlet("/RegisterServlet")
@MultipartConfig(
	    fileSizeThreshold = 1024 * 1024,
	    maxFileSize = 1024 * 1024 * 5,
	    maxRequestSize = 1024 * 1024 * 10
	)
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	   String name = request.getParameter("name");
           String city = request.getParameter("city");
           String address = request.getParameter("address");
           String adhar = request.getParameter("adhar");
           String contact = request.getParameter("contact");
           String email = request.getParameter("email");
           String pass = request.getParameter("password");
           String conpass = request.getParameter("confirmPassword");
           
           Part imagePart = request.getPart("profileImage");

   	    String header = imagePart.getHeader("content-disposition");
   	    String fileName = header.substring(
   	            header.indexOf("filename=\"") + 10,
   	            header.length() - 1
   	    );

   	   
   	    String uploadPath = getServletContext().getRealPath("") + "images";
   	    File uploadDir = new File(uploadPath);
   	    if (!uploadDir.exists()) uploadDir.mkdir();

   	    imagePart.write(uploadPath + File.separator + fileName);
           
           
           String country = request.getParameter("country");
           String state = request.getParameter("state");
           String pincode = request.getParameter("pincode");

           Trekker t = new Trekker();

           
           if (name == null || name.trim().isEmpty()) {
               request.setAttribute("error", "Name is required");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setName(name);

           
           if (city == null || city.trim().isEmpty()) {
               request.setAttribute("error", "City is required");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setCity(city);

           
           if (address == null || address.trim().isEmpty()) {
               request.setAttribute("error", "Address is required");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setAddress(address);

          
           if (adhar == null || !adhar.matches("^[2-9][0-9]{11}$")) {
               request.setAttribute("error", "Invalid Aadhar format");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setAdhar(adhar);

           if (contact == null || !contact.matches("^[7-9][0-9]{9}$")) {
               request.setAttribute("error", "Invalid Mobile number format");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setContact(contact);

         
           if (email == null || !email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
               request.setAttribute("error", "Invalid Email format");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setEmail(email);

           
           String regexPassword = "^(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])(?=.*[#?!@$%^&*-]).{4,}$";
           if (pass == null || !pass.matches(regexPassword)) {
               request.setAttribute("error", "Password must include upper, lower, digit & special char");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }


           if (conpass == null || !conpass.equals(pass)) {
               request.setAttribute("error", "Passwords do not match");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setPass(pass);

         
           if (imagePart == null) {
               request.setAttribute("error", "Profile image required");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setImg(fileName);
           
           
           
           
           
           if (country == null ) {
               request.setAttribute("error", "Country is required");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setCountry(country);


           if (state == null ) {
               request.setAttribute("error", "State is required");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setState(state);

         
           if (pincode == null) {
               request.setAttribute("error", "Picode is required");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
           t.setPincode(pincode);

           try {
               RegisterDAO rd = new RegisterDAO();

              
               if (rd.check(t)) {
                   request.setAttribute("error", "Email Already Exists...Please Login");
                   request.getRequestDispatcher("Register.jsp").forward(request, response);
                   return;
               }

              
               boolean st = rd.insert(t);
               if (st) {
                   // Send Email
                   EmailUtil.sendWelcomeEmail(email, name);

                   HttpSession session = request.getSession();
                   	session.setAttribute("info", session);
                   response.sendRedirect("Login.jsp");
                   return;
               } else {
                   request.setAttribute("error", "Registration failed. Try again.");
                   request.getRequestDispatcher("Register.jsp").forward(request, response);
                   return;
               }

           } catch (ClassNotFoundException | SQLException e) {
               e.printStackTrace();
               request.setAttribute("error", "Server error occurred");
               request.getRequestDispatcher("Register.jsp").forward(request, response);
               return;
           }
       } 
}
