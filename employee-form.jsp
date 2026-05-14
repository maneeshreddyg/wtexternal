<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.company.Employee" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Management Application</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <header class="bg-primary text-white text-center py-3">
        <h2>VNRVJIET - Employee Management</h2>
    </header>

    <div class="container mt-5">
        <div class="row">
            <div class="col-md-6 offset-md-3">
                <div class="card">
                    <div class="card-header text-center">
                        <%
                            Employee employee = (Employee) request.getAttribute("employee");
                            if (employee != null) {
                        %>
                            <h3>Edit Employee</h3>
                        <% } else { %>
                            <h3>Add New Employee</h3>
                        <% } %>
                    </div>
                    <div class="card-body">
                        <% if (employee != null) { %>
                            <form action="update" method="post">
                                <input type="hidden" name="id" value="<%= employee.getId() %>" />
                        <% } else { %>
                            <form action="insert" method="post">
                        <% } %>

                            <div class="mb-3">
                                <label class="form-label">Employee Name</label>
                                <input type="text" value="<%= employee != null ? employee.getName() : "" %>" class="form-control" name="name" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Email Address</label>
                                <input type="email" value="<%= employee != null ? employee.getEmail() : "" %>" class="form-control" name="email" required>
                            </div>

                            <div class="mb-3">
                                <label class="form-label">Department</label>
                                <input type="text" value="<%= employee != null ? employee.getDepartment() : "" %>" class="form-control" name="department" required>
                            </div>
                            
                            <div class="mb-3">
                                <label class="form-label">Salary</label>
                                <input type="number" step="0.01" value="<%= employee != null ? employee.getSalary() : "" %>" class="form-control" name="salary" required>
                            </div>

                            <button type="submit" class="btn btn-primary w-100">Save</button>
                            <a href="list" class="btn btn-secondary w-100 mt-2">Cancel</a>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
