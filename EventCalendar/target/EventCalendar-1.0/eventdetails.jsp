<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.calendarapp.model.Event" %>
<%
    Event event = (Event) request.getAttribute("event");
%>
<html>
<head>
    <title>Event details</title>
    <link rel="stylesheet" href="css/style.css">
    <style>.label { font-weight: bold; }</style>
</head>
<body>
    <h2>Event details</h2>
    <% if (event != null) { %>
        <p><span class="label">Title:</span> <%= event.getTitle() %></p>
        <p><span class="label">Date:</span> <%= event.getDate() %></p>
        <p><span class="label">Category:</span> <%= event.getCategory() %></p>
        <p><span class="label">Description:</span> <%= event.getDescription() %></p>
        <p><a href="calendar">← Back to calendar</a></p>
    <% } else { %>
        <p>Event not found.</p>
        <p><a href="calendar">← Back to calendar</a></p>
    <% } %>
</body>
</html>
