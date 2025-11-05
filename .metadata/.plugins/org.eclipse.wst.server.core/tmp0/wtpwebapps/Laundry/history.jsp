<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.model.Student, com.model.WashRequest, com.DAO.WashRequestDAO" %>

<%
    Student student = (Student) session.getAttribute("student");
    if (student == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    WashRequestDAO dao = new WashRequestDAO();
    List<WashRequest> completedList = dao.getCompletedWashRequestsByStudent(student.getRegNo());
%>

<!DOCTYPE html>
<html lang="en" class="h-full">
<head>
  <meta charset="UTF-8">
  <title>Laundry History | Laundry App</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: { sans: ['Inter', 'sans-serif'] },
          colors: {
            primary: '#2563eb',
            secondary: '#9333ea',
          },
        },
      },
    };
  </script>
</head>

<body class="bg-gradient-to-br from-blue-50 via-purple-50 to-indigo-100 min-h-screen font-sans flex flex-col">

  <!-- Header -->
  <header class="bg-white/80 backdrop-blur-md shadow-md p-4 sticky top-0 z-10 border-b border-gray-200">
    <div class="max-w-5xl mx-auto flex justify-between items-center">
      <h1 class="text-xl text-gray-800 font-semibold">
        👋 Welcome, <span class="text-primary font-bold"><%= student.getName() %></span>
      </h1>
      <a href="student_dashboard.jsp" 
         class="text-sm font-medium text-indigo-600 hover:text-indigo-800 bg-indigo-100 hover:bg-indigo-200 px-4 py-2 rounded-lg transition">
        ⬅ Back to Dashboard
      </a>
    </div>
  </header>

  <!-- Main -->
  <main class="flex-1 py-10 px-6 md:px-12 lg:px-20">
    <div class="max-w-5xl mx-auto bg-white/80 backdrop-blur-md rounded-3xl shadow-2xl border border-gray-200 p-8 transition">

      <div class="flex flex-col md:flex-row justify-between items-center mb-8 gap-4">
        <div>
          <h2 class="text-3xl font-bold text-gray-800 mb-1">Your Laundry History</h2>
          <p class="text-sm text-gray-500">All your completed washes are listed below</p>
        </div>
      </div>

      <% if (completedList != null && !completedList.isEmpty()) { %>
        <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
          <% for (WashRequest wr : completedList) { %>
            <div class="bg-white rounded-2xl shadow-lg border border-gray-100 p-5 hover:shadow-xl transition-all duration-300">
              <div class="flex justify-between items-center mb-3">
                <h3 class="text-lg font-semibold text-gray-800">Token: <%= wr.getToken() %></h3>
                <span class="bg-green-100 text-green-700 text-xs font-bold px-3 py-1 rounded-full">
                  COMPLETED
                </span>
              </div>

              <div class="text-gray-700 text-sm space-y-1">
                <p><strong>Reg No:</strong> <%= wr.getRegNo() %></p>
                <p><strong>No. of Clothes:</strong> <%= wr.getNoOfClothes() %></p>
                <p><strong>Date Submitted:</strong> 
                  <%= wr.getDateSubmitted() != null ? wr.getDateSubmitted() : "N/A" %>
                </p>
                <p><strong>Date Received:</strong> 
                  <%= wr.getDateReceived() != null ? wr.getDateReceived() : "N/A" %>
                </p>
              </div>

              <div class="mt-4 border-t pt-3 text-sm text-gray-500">
                <p>✅ Wash completed successfully. Thank you for using our service!</p>
              </div>
            </div>
          <% } %>
        </div>
      <% } else { %>
        <div class="text-center py-20">
          <p class="text-gray-500 text-lg">🧺 No completed laundry requests found yet.</p>
          <a href="student_dashboard.jsp"
             class="mt-4 inline-block bg-blue-600 hover:bg-blue-700 text-white font-semibold px-5 py-2 rounded-lg shadow transition">
             Wash Now
          </a>
        </div>
      <% } %>
    </div>
  </main>

  <!-- Footer -->
  <footer class="text-center text-gray-500 text-sm py-6">
    © 2025 Laundry Management System — All Rights Reserved.
  </footer>

</body>
</html>
