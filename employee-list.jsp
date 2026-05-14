<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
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
            <div class="col-md-12">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h3>List of Employees</h3>
                    <a href="<%=request.getContextPath()%>/new" class="btn btn-success">Add New Employee</a>
                </div>
                <table class="table table-bordered table-striped">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Department</th>
                            <th>Salary</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Employee> listEmployee = (List<Employee>) request.getAttribute("listEmployee");
                            if (listEmployee != null && !listEmployee.isEmpty()) {
                                for (Employee employee : listEmployee) {
                        %>
                            <tr>
                                <td><%= employee.getId() %></td>
                                <td><%= employee.getName() %></td>
                                <td><%= employee.getEmail() %></td>
                                <td><%= employee.getDepartment() %></td>
                                <td>$<%= employee.getSalary() %></td>
                                <td>
                                    <a href="edit?id=<%= employee.getId() %>" class="btn btn-sm btn-warning">Edit</a>
                                    <a href="delete?id=<%= employee.getId() %>" class="btn btn-sm btn-danger" onclick="return confirm('Are you sure you want to delete this employee?');">Delete</a>
                                </td>
                            </tr>
                        <%
                                }
                            } else {
                        %>
                            <tr>
                                <td colspan="6" class="text-center">No employees found.</td>
                            </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
