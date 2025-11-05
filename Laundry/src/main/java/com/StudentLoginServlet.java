package com;

import com.DAO.StudentDAO;
import com.DAO.WashRequestDAO;
import com.model.Student;
import com.model.WashRequest;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;

@WebServlet("/studentLogin")
public class StudentLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // --- Get form parameters ---
        String block = request.getParameter("block");
        String regNo = request.getParameter("studentId");
        String password = request.getParameter("studentPassword");

        StudentDAO studentDAO = new StudentDAO();
        Student student = studentDAO.validateStudent(regNo, password);

        if (student != null) {
            // --- Valid credentials ---
            HttpSession session = request.getSession();
            session.setAttribute("student", student);

            // --- Check for existing pending wash request ---
            WashRequestDAO washDAO = new WashRequestDAO();
            WashRequest pendingRequest = washDAO.getPendingRequestByStudent(regNo);
            

            if (pendingRequest != null) {
                // Student already has a pending request → show dashboard with it
                session.setAttribute("pendingRequest", pendingRequest);
            }

            // Redirect to student dashboard
            response.sendRedirect("student_dashboard.jsp");

        } else {
            // --- Invalid credentials ---
            request.setAttribute("errorMessage", "Invalid Registration Number or Password!");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
}
