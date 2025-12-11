 package com.calendarapp.controller;

import com.calendarapp.dao.EventDao;
import com.calendarapp.model.Event;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Forward to addevent.jsp in root of webapp
        RequestDispatcher rd = request.getRequestDispatcher("/addevent.jsp");
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String title = request.getParameter("title");
        String date = request.getParameter("date"); // yyyy-MM-dd
        String description = request.getParameter("description");
        String category = request.getParameter("category");

        Event e = new Event();
        e.setTitle(title);
        e.setDate(date);
        e.setDescription(description);
        e.setCategory(category);

        EventDao dao = new EventDao();
        dao.addEvent(e);

        // Redirect to calendar view for the event's month
        String[] parts = (date != null) ? date.split("-") : new String[] {"2025","12","01"};
        String year = parts[0];
        String month = parts[1];
        response.sendRedirect(request.getContextPath() + "/calendar?year=" + year + "&month=" + month);

    }
}
