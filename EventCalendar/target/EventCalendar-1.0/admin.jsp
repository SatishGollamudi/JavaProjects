<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, com.calendarapp.model.Event" %>
<%
    List<Event> events = (List<Event>) request.getAttribute("events");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/style.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <!-- Header -->
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Admin Dashboard</h2>
        <a href="admin/add" class="btn btn-success">+ Add New Event</a>
    </div>

    <!-- Error / Success Messages -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>
    <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
    </c:if>

    <!-- Events Table -->
    <div class="table-responsive">
        <table class="table table-bordered table-striped shadow-sm">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Date</th>
                    <th>Category</th>
                    <th>Description</th>
                    <th style="width:120px;">Action</th>
                </tr>
            </thead>
            <tbody>
                <% if (events != null && !events.isEmpty()) {
                       for (Event e : events) { %>
                    <tr>
                        <td><%= e.getId() %></td>
                        <td><%= e.getTitle() %></td>
                        <td><%= e.getDate() %></td>
                        <td><%= e.getCategory() %></td>
                        <td><%= e.getDescription() %></td>
                        
                    </tr>
                <%   }
                   } else { %>
                    <tr>
                        <td colspan="6" class="text-center">No events found.</td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
