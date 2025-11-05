package com;

import com.DAO.StaffDAO;
import com.model.Staff;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/staffLogin")
public class StaffLogin extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public StaffLogin() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Get staff login credentials from form
        String staffId = request.getParameter("staffId");
        String password = request.getParameter("password");

        // ✅ Validate credentials using DAO
        StaffDAO staffDAO = new StaffDAO();
        Staff staff = staffDAO.validateStaff(staffId, password);
        System.out.println(staff.getName());

        if (staff != null) {
            // ✅ Valid credentials — set staff in session
            HttpSession session = request.getSession();
            session.setAttribute("loggedStaff", staff);

            // ✅ Redirect to employee dashboard
            response.sendRedirect("employee_dashboard.jsp");
        } else {
            // ❌ Invalid credentials — send back to login with error
            request.setAttribute("errorMessage", "Invalid Staff ID or Password!");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}
