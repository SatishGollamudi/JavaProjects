package com.calendarapp.controller;

import com.calendarapp.dao.EventDao;
import com.calendarapp.model.Event;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

public class EventServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String yearParam = request.getParameter("year");
        String monthParam = request.getParameter("month");
        String idParam = request.getParameter("id");

        EventDao dao = new EventDao();

        // If an event ID is provided, show event details
        if (idParam != null) {
            try {
                int id = Integer.parseInt(idParam);
                Event event = dao.getEventById(id);
                request.setAttribute("event", event);
                RequestDispatcher rd = request.getRequestDispatcher("/eventdetails.jsp");
                rd.forward(request, response);
                return;
            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid event ID");
                return;
            }
        }

        // Otherwise, show calendar view
        int year = (yearParam != null) ? Integer.parseInt(yearParam) : 2025;
        int month = (monthParam != null) ? Integer.parseInt(monthParam) : 12;
        String monthYear = String.format("%04d-%02d", year, month);

        Map<String, List<Event>> eventMap = dao.getEventMapForMonth(monthYear);
        request.setAttribute("year", year);
        request.setAttribute("month", month);
        request.setAttribute("eventMap", eventMap);

        RequestDispatcher rd = request.getRequestDispatcher("/index.jsp");
        rd.forward(request, response);
    }
}
