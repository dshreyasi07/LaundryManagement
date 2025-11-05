package com;

import com.DAO.WashRequestDAO;
import com.DTO.WashRequestDTO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/blockFilter")
public class BlockFilterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public BlockFilterServlet() {
        super();
    }

    /**
     * Handles POST requests for block + status filtering.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String blockName = request.getParameter("block");
        String status = request.getParameter("status");

        // ✅ Validate input
        if (blockName == null || blockName.trim().isEmpty()) {
            blockName = "ALL";
        }
        if (status == null || status.trim().isEmpty()) {
            status = "ALL";
        }

        WashRequestDAO dao = new WashRequestDAO();
        List<WashRequestDTO> washList;

        
            washList = dao.getAllWashRequests(blockName, status);


        // ✅ Set list in session
        HttpSession session = request.getSession();
        session.setAttribute("filteredRequests", washList);
        session.setAttribute("selectedBlock", blockName);
        session.setAttribute("selectedStatus", status);

        // ✅ Redirect to dashboard
        response.sendRedirect("employee_dashboard.jsp");
    }
}
