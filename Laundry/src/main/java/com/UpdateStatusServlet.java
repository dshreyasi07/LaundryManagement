package com;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import com.DAO.WashRequestDAO;

@WebServlet("/updateStatus")
@MultipartConfig
public class UpdateStatusServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String regNo = request.getParameter("regNo");
        String newStatus = request.getParameter("newStatus");
        String block = request.getParameter("block");

        // Keep the selected filters
        String currentBlock = request.getParameter("currentBlock");
        String currentStatus = request.getParameter("currentStatus");

        if (regNo != null && newStatus != null && !regNo.isBlank() && !newStatus.isBlank()) {
            WashRequestDAO dao = new WashRequestDAO();
            dao.updateStatus(regNo, newStatus);
        }

        // Redirect back with the same filters
        String redirectURL = String.format("employee_dashboard.jsp?block=%s&status=%s",
                (currentBlock != null ? currentBlock : ""),
                (currentStatus != null ? currentStatus : ""));
        response.sendRedirect(redirectURL);
    }
}
