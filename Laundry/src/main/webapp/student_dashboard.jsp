<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.model.Student, com.model.WashRequest, com.DAO.WashRequestDAO" %>
<%
    Student student = (Student) session.getAttribute("student");
    WashRequestDAO dao = new WashRequestDAO();
    WashRequest wr = dao.getPendingRequestByStudent(student.getRegNo());
%>

<!DOCTYPE html>
<html lang="en" class="h-full">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Student Dashboard | Laundry App</title>

  <!-- Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: { sans: ['Inter', 'sans-serif'] },
        },
      },
    }
  </script>

  <style>
    body { display: flex; flex-direction: column; min-height: 100vh; }
    .main-content { flex-grow: 1; }
  </style>
</head>

<body class="bg-gray-50 font-sans">

  <!-- Header -->
  <header class="bg-white shadow-md p-4 sticky top-0 z-10">
    <div class="container mx-auto max-w-4xl flex justify-between items-center">
      <h1 class="text-xl text-gray-800">
        Welcome,
        <strong class="font-bold text-blue-600">
          <%= student != null ? student.getName() : "Student" %>
        </strong>
      </h1>
      <a href="index.jsp"
         class="text-sm font-medium text-red-500 hover:text-red-700 bg-red-100 hover:bg-red-200 px-3 py-2 rounded-lg transition-colors">
        Sign Out
      </a>
    </div>
  </header>

  <!-- Main Content -->
  <main class="main-content container mx-auto max-w-4xl p-4 md:p-6 pb-24">

   <div id="washNowContent">
  

  <% if (wr == null) { %>
    <!-- No pending request → Show the laundry form -->
    <div class="bg-white p-6 rounded-2xl shadow-lg border border-gray-200 mb-6">
      <h2 class="text-sm font-medium text-gray-500 uppercase tracking-wide">Remaining Washes</h2>
      <div class="text-5xl font-extrabold text-blue-600 mt-2">
        <%= student.getWashRemaining() %>
      </div>
      <p class="text-gray-600 mt-2">Submit a new laundry request below.</p>
    </div>

    <div class="bg-white p-6 rounded-2xl shadow-lg border border-gray-200">
      <h2 class="text-2xl font-bold text-gray-800 mb-5">New Laundry Request</h2>

      <form id="laundryForm" action="submitLaundry" method="post">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
          <div>
            <label for="tokenNo" class="block text-sm font-medium text-gray-700">Token No.</label>
            <input type="text" name="tokenNo" id="tokenNo" required
                   placeholder="Enter your 4-digit token number"
                   class="mt-1 w-full px-4 py-3 rounded-lg bg-gray-100 border border-gray-200 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:bg-white transition-all" />
          </div>

          <div>
            <label for="noOfClothes" class="block text-sm font-medium text-gray-700">Total No. of Clothes</label>
            <input type="number" name="noOfClothes" id="noOfClothes" min="1" required
                   placeholder="Enter total number of items"
                   class="mt-1 w-full px-4 py-3 rounded-lg bg-gray-100 border border-gray-200 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:bg-white transition-all" />
          </div>
        </div>

        <div class="mt-6">
          <label for="instructions" class="block text-sm font-medium text-gray-700">Special Instructions (Optional)</label>
          <textarea name="instructions" id="instructions" rows="3"
                    placeholder="e.g., Please use gentle wash for white shirt."
                    class="mt-1 w-full px-4 py-3 rounded-lg bg-gray-100 border border-gray-200 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:bg-white transition-all"></textarea>
        </div>

        <div class="mt-8">
          <button type="submit" 
                  class="w-full bg-blue-600 hover:bg-blue-700 text-white font-bold py-3 rounded-lg transition-colors duration-300 shadow-md hover:shadow-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2">
            Submit 1 Wash
          </button>
        </div>
      </form>
    </div>

  <% } else { %>
    <!-- Pending request exists → Show request details -->
    <div class="bg-white p-6 rounded-2xl shadow-lg border border-gray-200 mb-6">
      <h2 class="text-2xl font-bold text-gray-800 mb-4">Pending Laundry Request</h2>

      <div class="space-y-3 text-gray-700">
        <p><strong>Registration No:</strong> <%= wr.getRegNo() %></p>
        <p><strong>Token:</strong> <%= wr.getToken() %></p>
        <p><strong>No. of Clothes:</strong> <%= wr.getNoOfClothes() %></p>
        <p><strong>Status:</strong> 
          <span class="px-3 py-1 inline-flex text-sm font-semibold rounded-full bg-yellow-100 text-yellow-800">
            <%= wr.getStatus() %>
          </span>
        </p>
        <p><strong>Date Submitted:</strong> <%= wr.getDateSubmitted() %></p>
      </div>

      <div class="mt-6 text-center">
        <p class="text-gray-600 text-sm">You already have a pending laundry request. Please wait until it’s completed before submitting another one.</p>
      </div>
    </div>
  <% } %>
</div>
   


        <div class="mt-6">
          <p class="text-gray-600 text-sm italic">
            Note: You can submit a new request only after this one is completed.
          </p>
        </div>
      </div>
   
    </div>
  </main>

  <!-- Bottom Navigation -->
  <nav class="fixed bottom-0 left-0 right-0 bg-white border-t border-gray-200 shadow-lg z-10">
    <div class="container mx-auto max-w-4xl grid grid-cols-2">
      <button id="navWashNow" class="flex flex-col items-center justify-center p-3 text-blue-600 border-t-2 border-blue-600">
        <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
          <path stroke-linecap="round" stroke-linejoin="round" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
        </svg>
        <span class="text-xs font-medium">Wash Now</span>
      </button>
      <button id="navHistory"
        onclick="window.location.href='history.jsp'"
        class="flex flex-col items-center justify-center p-3 text-gray-500 border-t-2 border-transparent">
  <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6" fill="none"
       viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
    <path stroke-linecap="round" stroke-linejoin="round"
          d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
  </svg>
  <span class="text-xs font-medium">History</span>
</button>

    </div>
  </nav>

  <script>
    document.addEventListener("DOMContentLoaded", () => {
      const washNowContent = document.getElementById("washNowContent");
      const navWashNow = document.getElementById("navWashNow");
      const navHistory = document.getElementById("navHistory");

      function showWashNow() {
        washNowContent.classList.remove("hidden");
        navWashNow.classList.add("text-blue-600", "border-blue-600");
        navHistory.classList.add("text-gray-500", "border-transparent");
      }

      navWashNow.addEventListener("click", showWashNow);
      showWashNow(); // default
    });
  </script>

</body>
</html>
