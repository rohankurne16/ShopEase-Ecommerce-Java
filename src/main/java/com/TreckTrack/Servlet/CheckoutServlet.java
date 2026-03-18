package com.TreckTrack.Servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class CheckoutServlet
 */
@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        double subtotal = Double.parseDouble(request.getParameter("subtotal"));
        double tax = Double.parseDouble(request.getParameter("tax"));
        double total = Double.parseDouble(request.getParameter("total"));

        HttpSession session = request.getSession();
        session.setAttribute("subtotal", subtotal);
        session.setAttribute("tax", tax);
        session.setAttribute("total", total);

        RequestDispatcher rd = request.getRequestDispatcher("checkout2.jsp");
        rd.forward(request, response);
    }
}


