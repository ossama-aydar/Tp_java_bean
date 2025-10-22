package com.estn.servlets;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Random;

public class TraitementServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Etudiant etudiant = (Etudiant) request.getAttribute("etudiant");
        
        if (etudiant != null) {
            Random random = new Random();

            int centiemes = random.nextInt(2001); 
            double noteAleatoire = centiemes / 100.0; 
            
            etudiant.setNote(noteAleatoire);
            request.setAttribute("etudiant", etudiant);
        }
        RequestDispatcher dispatcher = request.getRequestDispatcher("/reponse.jsp");
        dispatcher.forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
