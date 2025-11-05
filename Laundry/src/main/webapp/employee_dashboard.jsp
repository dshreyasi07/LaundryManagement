<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.model.Staff, com.DTO.WashRequestDTO" %>


<%
    Staff staff = (Staff) session.getAttribute("loggedStaff");
    if (staff == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    List<WashRequestDTO> washRequests = (List<WashRequestDTO>) session.getAttribute("filteredRequests");
    String selectedBlock = request.getParameter("block") != null ? request.getParameter("block") : "";
    String selectedStatus = request.getParameter("status") != null ? request.getParameter("status") : "";
%>

<!DOCTYPE html>
<html lang="en" class="h-full">
<head>
  <meta charset="UTF-8">
  <title>Employee Dashboard | Laundry System</title>
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: { sans: ['Inter', 'sans-serif'] },
          colors: {
            primary: '#6366f1',
            secondary: '#8b5cf6',
          },
        },
      },
    }
  </script>
</head>

<body class="bg-gradient-to-br from-purple-50 via-blue-50 to-indigo-100 min-h-screen font-sans flex flex-col">

  <!-- Header -->
  <header class="bg-white/80 backdrop-blur-md border-b border-gray-200 sticky top-0 z-20">
    <div class="max-w-7xl mx-auto px-6 py-4 flex justify-between items-center">
      <h1 class="text-2xl font-semibold text-gray-800 tracking-tight">
        👋 Welcome, <span class="text-primary font-bold"><%= staff.getName() %></span>
      </h1>
      <a href="index.jsp" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-xl font-medium shadow-md transition">
        Logout
      </a>
    </div>
  </header>

  <!-- Main -->
  <main class="flex-1 py-10 px-6 md:px-12 lg:px-20">
    <div class="max-w-7xl mx-auto bg-white/80 backdrop-blur-md rounded-3xl shadow-2xl border border-gray-200 p-8 transition">
      <div class="flex flex-col md:flex-row justify-between items-center mb-8 gap-4">
        <div>
          <h2 class="text-3xl font-bold text-gray-800 mb-1">Laundry Requests</h2>
          <p class="text-sm text-gray-500">Monitor and manage all laundry service requests</p>
        </div>
      </div>

      <!-- Filters -->
      <form action="blockFilter" method="post" id="filterForm" class="flex flex-col md:flex-row items-center justify-between gap-4 mb-6 bg-gray-50 p-4 rounded-2xl shadow-inner">
        <div class="flex flex-wrap gap-4">
          <!-- Block -->
          <div>
            <label for="block" class="block text-sm font-semibold text-gray-700 mb-1">Select Block</label>
            <select id="block" name="block"
                    class="w-44 px-3 py-2 rounded-lg border border-gray-300 focus:ring-2 focus:ring-indigo-500 bg-white">
              <option value="">All Blocks</option>
              <option value="E" <%= "E".equals(selectedBlock) ? "selected" : "" %>>E</option>
              <option value="G" <%= "G".equals(selectedBlock) ? "selected" : "" %>>G</option>
              <option value="H" <%= "H".equals(selectedBlock) ? "selected" : "" %>>H</option>
              <option value="RGT" <%= "RGT".equals(selectedBlock) ? "selected" : "" %>>RGT</option>
              <option value="LH1" <%= "LH1".equals(selectedBlock) ? "selected" : "" %>>LH1</option>
              <option value="LH1-A" <%= "LH1-A".equals(selectedBlock) ? "selected" : "" %>>LH1-A</option>
            </select>
          </div>

          <!-- Status -->
          <div>
            <label for="status" class="block text-sm font-semibold text-gray-700 mb-1">Select Status</label>
            <select id="status" name="status"
                    class="w-44 px-3 py-2 rounded-lg border border-gray-300 focus:ring-2 focus:ring-indigo-500 bg-white">
              <option value="">All</option>
              <option value="PENDING" <%= "PENDING".equals(selectedStatus) ? "selected" : "" %>>Pending</option>
              <option value="IN PROGRESS" <%= "IN PROGRESS".equals(selectedStatus) ? "selected" : "" %>>In Progress</option>
              <option value="COMPLETED" <%= "COMPLETED".equals(selectedStatus) ? "selected" : "" %>>Completed</option>
            </select>
          </div>
        </div>

        <!-- Search -->
        <button type="submit" id="searcBtn"
                class="bg-gradient-to-r from-indigo-500 to-purple-500 hover:from-indigo-600 hover:to-purple-600 text-white font-semibold px-6 py-2 rounded-lg shadow-md hover:shadow-lg transition">
          🔍 Search
        </button>
      </form>

      <!-- Table -->
      <div class="overflow-x-auto">
        <table class="min-w-full border border-gray-200 rounded-lg overflow-hidden">
          <thead class="bg-gradient-to-r from-indigo-100 to-purple-100">
            <tr>
              <th class="px-6 py-3 text-left text-xs font-semibold text-gray-700 uppercase">Reg No</th>
              <th class="px-6 py-3 text-left text-xs font-semibold text-gray-700 uppercase">Name</th>
              <th class="px-6 py-3 text-left text-xs font-semibold text-gray-700 uppercase">Block</th>
              <th class="px-6 py-3 text-left text-xs font-semibold text-gray-700 uppercase">Clothes</th>
              <th class="px-6 py-3 text-left text-xs font-semibold text-gray-700 uppercase">Date</th>
              <th class="px-6 py-3 text-left text-xs font-semibold text-gray-700 uppercase">Status</th>
              <th class="px-6 py-3 text-left text-xs font-semibold text-gray-700 uppercase">Action</th>
            </tr>
          </thead>
          <tbody class="bg-white divide-y divide-gray-200">
            <%
              if (washRequests != null && !washRequests.isEmpty()) {
                for (WashRequestDTO wr : washRequests) {
                    String status = wr.getStatus() != null ? wr.getStatus().trim().toUpperCase() : "";
            %>
            <tr class="hover:bg-gray-50 transition">
              <td class="px-6 py-4 text-sm font-medium text-gray-800"><%= wr.getRegNo() %></td>
              <td class="px-6 py-4 text-sm text-gray-700"><%= wr.getStudentName() %></td>
              <td class="px-6 py-4 text-sm text-gray-700 font-semibold"><%= wr.getBlock() %></td>
              <td class="px-6 py-4 text-sm text-gray-700"><%= wr.getNoOfClothes() %></td>
              <td class="px-6 py-4 text-sm text-gray-500"><%= wr.getDateSubmitted() %></td>
              <td class="px-6 py-4 text-sm">
                <% if ("PENDING".equals(status)) { %>
                  <span class="bg-red-100 text-red-700 px-3 py-1 rounded-full text-xs font-bold">PENDING</span>
                <% } else if ("IN PROGRESS".equals(status)) { %>
                  <span class="bg-yellow-100 text-yellow-700 px-3 py-1 rounded-full text-xs font-bold">IN PROGRESS</span>
                <% } else if ("COMPLETED".equals(status)) { %>
                  <span class="bg-green-100 text-green-700 px-3 py-1 rounded-full text-xs font-bold">COMPLETED</span>
                <% } else { %>
                  <span class="bg-gray-100 text-gray-700 px-3 py-1 rounded-full text-xs font-bold"><%= status %></span>
                <% } %>
              </td>

              <td class="px-6 py-4 text-sm text-center">
                <% if ("PENDING".equals(status)) { %>
                  <form action="updateStatus" method="post" class="inline">
    <input type="hidden" name="regNo" value="<%= wr.getRegNo() %>">
    <input type="hidden" name="block" value="<%= wr.getBlock() %>">
    <input type="hidden" name="newStatus" value="IN PROGRESS">

    <!-- Preserve current filters -->
    <input type="hidden" name="currentBlock" value="<%= selectedBlock %>">
    <input type="hidden" name="currentStatus" value="<%= selectedStatus %>">

    <button type="button"
    class="bg-yellow-400 hover:bg-yellow-500 text-white font-medium px-3 py-1 rounded-lg text-xs shadow transition"
    onclick="updateStatus('<%= wr.getRegNo() %>', 'IN PROGRESS', '<%= wr.getBlock() %>', '<%= selectedBlock %>', '<%= selectedStatus %>')">
    Start
</button>
</form>
                <% } else if ("IN PROGRESS".equals(status)) { %>
                  <form action="updateStatus" method="post" class="inline">
    <input type="hidden" name="regNo" value="<%= wr.getRegNo() %>">
    <input type="hidden" name="block" value="<%= wr.getBlock() %>">
    <input type="hidden" name="newStatus" value="COMPLETED">

    <!-- Preserve current filters -->
    <input type="hidden" name="currentBlock" value="<%= selectedBlock %>">
    <input type="hidden" name="currentStatus" value="<%= selectedStatus %>">

    <button type="button"
    class="bg-green-500 hover:bg-green-600 text-white font-medium px-3 py-1 rounded-lg text-xs shadow transition"
    onclick="updateStatus('<%= wr.getRegNo() %>', 'COMPLETED', '<%= wr.getBlock() %>', '<%= selectedBlock %>', '<%= selectedStatus %>')">
    Complete
</button>
</form>
                <% } else { %>
                  <span class="text-gray-400 text-xs">—</span>
                <% } %>
              </td>
            </tr>
            <% } } else { %>
            <tr>
              <td colspan="7" class="text-center py-12 text-gray-500 font-medium">
                🚫 No laundry requests found for the selected criteria.
              </td>
            </tr>
            <% } %>
          </tbody>
        </table>
      </div>
    </div>
  </main>
</body>
<script>
function updateStatus(regNo, newStatus, block, currentBlock, currentStatus) {
    const formData = new FormData();
    formData.append("regNo", regNo);
    formData.append("newStatus", newStatus);
    formData.append("block", block);
    formData.append("currentBlock", currentBlock);
    formData.append("currentStatus", currentStatus);

    fetch("updateStatus", {
        method: "POST",
        body: formData
    })
    .then(response => {
    if (response.ok) {
        setTimeout(() => {
            const form = document.getElementById("filterForm");
            if (form) form.submit(); // ✅ directly resubmit the same filter form
        }, 500);
    } else {
        alert("Failed to update status!");
    }
})

    .catch(err => {
        console.error("Error:", err);
        alert("Error updating status!");
    });
}

</script>
</html>
