<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.time.*, java.util.*, com.calendarapp.model.Event" %>

<%
    int year = (request.getAttribute("year") != null) ? (Integer) request.getAttribute("year") : 2025;
    int month = (request.getAttribute("month") != null) ? (Integer) request.getAttribute("month") : 12;

    YearMonth ym = YearMonth.of(year, month);
    LocalDate firstDay = ym.atDay(1);
    DayOfWeek startDay = firstDay.getDayOfWeek();
    int offset = startDay.getValue() % 7;
    int daysInMonth = ym.lengthOfMonth();

    Map<String, List<Event>> eventMap = (Map<String, List<Event>>) request.getAttribute("eventMap");

    YearMonth prev = ym.minusMonths(1);
    YearMonth next = ym.plusMonths(1);
%>

<html>
<head>
    <title>Event Calendar – <%= ym.getMonth() %> <%= year %></title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        .calendar { display: grid; grid-template-columns: repeat(7, 1fr); gap: 8px; }
        .day { border: 1px solid #ccc; min-height: 100px; padding: 5px; border-radius: 6px; background:#f9f9f9; }
        .day-number { font-weight: bold; }
        .event { display:block; margin-top:4px; font-size:0.9em; text-decoration:none; }
        .event.Religious { color: purple; }
        .event.Cultural { color: green; }
        .event.Workshop { color: blue; }
        .event:hover { text-decoration: underline; }
        .nav { margin-bottom: 12px; }
        .nav a { margin-right: 10px; }
        .actions { margin-bottom: 12px; }
    </style>
</head>
<body>
    <h2>Event Calendar – <%= ym.getMonth() %> <%= year %></h2>

    <div class="nav">
        <a href="calendar?year=<%= prev.getYear() %>&month=<%= prev.getMonthValue() %>">← Previous</a>
        <a href="calendar?year=<%= next.getYear() %>&month=<%= next.getMonthValue() %>">Next →</a>
    </div>

    <div class="actions">
        <a href="admin/add">+ Add event</a>
    </div>

    <div class="calendar">
        <% for (int i = 0; i < offset; i++) { %>
            <div class="day"></div>
        <% } %>

        <% for (int day = 1; day <= daysInMonth; day++) {
                String dateStr = String.format("%04d-%02d-%02d", year, month, day);
                List<Event> events = (eventMap != null) ? eventMap.get(dateStr) : null;
        %>
            <div class="day">
                <div class="day-number"><%= day %></div>
                <% if (events != null && !events.isEmpty()) {
                       for (Event e : events) { %>
                    <a href="event?id=<%= e.getId() %>" class="event <%= e.getCategory() %>">
                        <%= e.getTitle() %>
                    </a>
                <%   }
                   } %>
            </div>
        <% } %>
    </div>
</body>
</html>
