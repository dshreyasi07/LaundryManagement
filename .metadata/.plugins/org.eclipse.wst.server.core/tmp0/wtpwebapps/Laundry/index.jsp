<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    

<!DOCTYPE html>
<html lang="en" class="h-full">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Laundry App | Hostel Login</title>
  <!-- Load Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: {
            sans: ['Inter', 'sans-serif'],
          },
        },
      },
    }
  </script>
  <style>
    /* A simple fade-in animation for the main card */
    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }
    .fade-in-card {
      animation: fadeIn 0.6s ease-out forwards;
    }
  </style>
</head>
<body class="h-full flex items-center justify-center bg-gradient-to-br from-blue-100 via-blue-50 to-purple-100 font-sans p-6">

  <div class="w-full max-w-4xl fade-in-card">
    <!-- Header -->
    <header class="text-center mb-8">
      <h1 class="text-3xl md:text-4xl font-bold text-blue-800">
        WashBuddy
      </h1>
      <p class="text-lg text-gray-600 mt-2">Please log in to continue</p>
    </header>

    <!-- Main Login Container -->
    <div class="bg-white rounded-2xl shadow-2xl grid grid-cols-1 md:grid-cols-2 overflow-hidden border border-gray-200">
      
      <!-- Student Login Section -->
      <div class="p-8 md:p-12">
        <form id="studentForm" action="studentLogin" method="post" class="flex flex-col h-full">
        <%
        String msg=(String)request.getAttribute("errorMessage");
        if(msg!=null && msg.contains("Invalid"))
        {
        	%>
        	
        <h4 style="color:red">Invalid Credentials Try again </h4>
        
       <% } %>
          <div class="flex-grow">
            <!-- Icon and Title -->
            <div class="flex items-center space-x-3 mb-6">
              <div class="bg-blue-100 p-3 rounded-full">
                <!-- SVG User Icon -->
                <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-blue-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                </svg>
              </div>
              <h2 class="text-2xl font-bold text-gray-800">Student Login</h2>
            </div>
            
            <!-- Student Form Inputs -->
            <div class="space-y-5">
              <!-- ADDED: Block Selector for Student -->
              <div>
                <label for="studentBlock" class="block text-sm font-medium text-gray-700 mb-1">Block</label>
                <select name="block" id="studentBlock" required
                        class="w-full px-4 py-3 rounded-lg bg-gray-100 border border-gray-200 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:bg-white transition-all appearance-none">
                  <option value="" disabled selected>Select your block</option>
                  <option value="E">Block E</option>
                  <option value="F">Block F</option>
                  <option value="G">Block G</option>
                  <option value="H">Block h</option>
                  <option value="RGT">Block RGT</option>
                  <option value="LH1">Block LH1</option>
                  <option value="LH1-A">Block LH1-A</option>
                </select>
              </div>
              
              <div>
                <label for="studentId" class="block text-sm font-medium text-gray-700 mb-1">Registration Number</label>
                <input type="text" name="studentId" id="studentId" placeholder="e.g., 21BCE1234" required 
                       class="w-full px-4 py-3 rounded-lg bg-gray-100 border border-gray-200 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:bg-white transition-all" />
              </div>
              <div>
                <label for="studentPassword" class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                <div class="relative">
                  <input type="password" name="studentPassword" id="studentPassword" placeholder="••••••••" required 
                         class="w-full px-4 py-3 pr-10 rounded-lg bg-gray-100 border border-gray-200 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:bg-white transition-all" />
                  <button type="button" id="toggleStudentPassword" class="absolute inset-y-0 right-0 flex items-center pr-3 text-gray-500 hover:text-gray-700 focus:outline-none">
                    <!-- Eye Icon -->
                    <svg id="studentEyeIcon" xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                      <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                      <path stroke-linecap="round" stroke-linejoin="round" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                    </svg>
                    <!-- Eye Slash Icon (hidden by default) -->
                    <svg id="studentEyeSlashIcon" xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 hidden" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                      <path stroke-linecap="round" stroke-linejoin="round" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.477 0-8.268-2.943-9.542-7 1.274-4.057 5.064 7 9.542-7 .847 0 1.672.11 2.458.315M15 12a3 3 0 11-6 0 3 3 0 016 0zm6 0c.032-.149.06-.297.08-.447M3 3l18 18" />
                    </svg>
                  </button>
                </div>
              </div>
            </div>

            <!-- Student Error Message Container -->
            <div id="studentError" class="hidden mt-4 text-sm text-center text-red-600 font-medium bg-red-100 p-3 rounded-lg">
              <!-- Error message will be inserted here by JS -->
            </div>
          </div>

          <!-- Student Submit Button -->
          <div class="mt-8">
            <button type="submit" 
                    class="w-full bg-blue-600 hover:bg-blue-700 text-white font-bold py-3 rounded-lg transition-colors duration-300 shadow-md hover:shadow-lg focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2">
              Login as Student
            </button>
            <p class="text-xs text-gray-500 text-center mt-3">For hostel students - laundry pickup & tracking</p>
          </div>
        </form>
      </div>

      <!-- Divider (Removed from grid flow) -->
      <!-- <div class="hidden md:flex items-center justify-center">
        <div class="w-px h-3/4 bg-gray-200"></div>
      </div> -->

      <!-- Employee Login Section -->
      <div class="p-8 md:p-12 bg-gray-50/50 md:rounded-r-2xl border-l border-gray-200">
        <form id="employeeForm" action="staffLogin" method="post" class="flex flex-col h-full">
        <%
        String msg2=(String)request.getAttribute("errorMessage");
        if(msg2!=null && msg2.contains("Invalid"))
        {
        	%>
        	
        <h4 style="color:red">Invalid Credentials Try again </h4>
        
       <% } %>
          <div class="flex-grow">
            <!-- Icon and Title -->
            <div class="flex items-center space-x-3 mb-6">
              <div class="bg-purple-100 p-3 rounded-full">
                <!-- SVG Briefcase Icon -->
                <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 text-purple-600" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-.62-9-1.745M16 6V4a2 2 0 00-2-2h-4a2 2 0 00-2 2v2m4 6h.01M5 20h14a2 2 0 002-2V8a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                </svg>
              </div>
              <h2 class="text-2xl font-bold text-gray-800">Staff Login</h2>
            </div>
            
            <!-- Employee Form Inputs -->
            <div class="space-y-5">
              <!-- ADDED: Block Selector for Staff -->
              

              <div>
                <label for="empId" class="block text-sm font-medium text-gray-700 mb-1">Employee ID</label>
                <input type="text" name="staffId" id="empId" placeholder="e.g., EMP001" required 
                       class="w-full px-4 py-3 rounded-lg bg-gray-100 border border-gray-200 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:bg-white transition-all" />
              </div>
              <div>
                <label for="empPassword" class="block text-sm font-medium text-gray-700 mb-1">Password</label>
                <div class="relative">
                  <input type="password" name="password" id="empPassword" placeholder="••••••••" required 
                         class="w-full px-4 py-3 pr-10 rounded-lg bg-gray-100 border border-gray-200 focus:outline-none focus:ring-2 focus:ring-purple-500 focus:bg-white transition-all" />
                  <button type="button" id="toggleEmployeePassword" class="absolute inset-y-0 right-0 flex items-center pr-3 text-gray-500 hover:text-gray-700 focus:outline-none">
                    <!-- Eye Icon -->
                    <svg id="employeeEyeIcon" xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                      <path stroke-linecap="round" stroke-linejoin="round" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                      <path stroke-linecap="round" stroke-linejoin="round" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z" />
                    </svg>
                    <!-- Eye Slash Icon (hidden by default) -->
                    <svg id="employeeEyeSlashIcon" xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 hidden" fill="none" viewBox="0 0 24 24" stroke="currentColor" stroke-width="2">
                      <path stroke-linecap="round" stroke-linejoin="round" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.477 0-8.268-2.943-9.542-7 1.274-4.057 5.064 7 9.542-7 .847 0 1.672.11 2.458.315M15 12a3 3 0 11-6 0 3 3 0 016 0zm6 0c.032-.149.06-.297.08-.447M3 3l18 18" />
                    </svg>
                  </button>
                </div>
              </div>
            </div>

            <!-- Employee Error Message Container -->
            <div id="employeeError" class="hidden mt-4 text-sm text-center text-red-600 font-medium bg-red-100 p-3 rounded-lg">
              <!-- Error message will be inserted here by JS -->
            </div>
          </div>

          <!-- Employee Submit Button -->
          <div class="mt-8">
            <button type="submit" 
                    class="w-full bg-purple-600 hover:bg-purple-700 text-white font-bold py-3 rounded-lg transition-colors duration-300 shadow-md hover:shadow-lg focus:outline-none focus:ring-2 focus:ring-purple-500 focus:ring-offset-2">
              Login as Staff
            </button>
            <p class="text-xs text-gray-500 text-center mt-3">For laundry staff - manage orders & delivery</p>
          </div>
        </form>
      </div>
    </div>

  </div>

  <script>
    // This script checks for URL parameters to show login errors
    // It replaces the need for alert()
    document.addEventListener("DOMContentLoaded", () => {
      const params = new URLSearchParams(window.location.search);
      const studentError = document.getElementById("studentError");
      const employeeError = document.getElementById("employeeError");
      const errorMessage = "Invalid credentials. Please try again.";

      if (params.get('error') === 'student') {
        studentError.textContent = errorMessage;
        studentError.classList.remove('hidden');
      }

      if (params.get('error') === 'employee') {
        employeeError.textContent = errorMessage;
        employeeError.classList.remove('hidden');
      }

      // --- Password Toggle Logic ---
    
      // Helper function to toggle password
      const setupPasswordToggle = (inputId, buttonId, eyeIconId, eyeSlashIconId) => {
        const passwordInput = document.getElementById(inputId);
        const toggleButton = document.getElementById(buttonId);
        const eyeIcon = document.getElementById(eyeIconId);
        const eyeSlashIcon = document.getElementById(eyeSlashIconId);

        if (passwordInput && toggleButton && eyeIcon && eyeSlashIcon) {
          toggleButton.addEventListener("click", () => {
            if (passwordInput.type === "password") {
              passwordInput.type = "text";
              eyeIcon.classList.add("hidden");
              eyeSlashIcon.classList.remove("hidden");
            } else {
              passwordInput.type = "password";
              eyeIcon.classList.remove("hidden");
              eyeSlashIcon.classList.add("hidden");
            }
          });
        }
      };

      // Setup toggles for both password fields
      setupPasswordToggle("studentPassword", "toggleStudentPassword", "studentEyeIcon", "studentEyeSlashIcon");
      setupPasswordToggle("empPassword", "toggleEmployeePassword", "employeeEyeIcon", "employeeEyeSlashIcon");
      
      // --- End Password Toggle Logic ---
    });
  </script>

</body>
</html>

