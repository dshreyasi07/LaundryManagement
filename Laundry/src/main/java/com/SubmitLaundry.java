package com;

import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.DAO.StudentDAO;

/**
 * Servlet implementation class SubmitLaundry
 */


import com.DAO.WashRequestDAO;
import com.model.WashRequest;
import com.model.Student;



@WebServlet("/submitLaundry")
public class SubmitLaundry extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("student") == null) {
            response.sendRedirect("index.jsp");
            return;
        }

        Student student = (Student) session.getAttribute("student");
        String regNo = student.getRegNo();
        String token = request.getParameter("tokenNo");
        String noOfClothesStr = request.getParameter("noOfClothes");

        if (token == null || noOfClothesStr == null || token.isEmpty() || noOfClothesStr.isEmpty()) {
            response.sendRedirect("student_dashboard.jsp?error=Missing+fields");
            return;
        }

        int noOfClothes = Integer.parseInt(noOfClothesStr);
        WashRequestDAO dao = new WashRequestDAO();

        // Check if a pending request already exists
        WashRequest existing = dao.getPendingRequestByStudent(regNo);
        if (existing != null) {
            
            response.sendRedirect("student_dashboard.jsp?info=Pending+request+already+exists");
            return;
        }
        StudentDAO std=new StudentDAO();
        // Create new wash request
        WashRequest wr = new WashRequest();
        wr.setRegNo(regNo);
        wr.setNoOfClothes(noOfClothes);
        wr.setToken(token);
        wr.setStatus("PENDING");

        boolean success = dao.addWashRequest(wr);

        if (success) {
            // Fetch the latest pending request and set in session
            

            // Optional: reduce remaining washes
            int remaining = student.getWashRemaining() - 1;
            student.setWashRemaining(remaining);
            boolean updateRemaining=std.updateWashCount(regNo, remaining);
            session.setAttribute("student", student);

            response.sendRedirect("student_dashboard.jsp?success=Request+submitted");
        } else {
            response.sendRedirect("student_dashboard.jsp?error=Failed+to+submit");
        }
    }
}

