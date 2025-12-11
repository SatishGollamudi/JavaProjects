package com.calendarapp.dao;

import com.calendarapp.model.Event;
import com.calendarapp.util.DBUtil;
import java.sql.*;
import java.util.*;

public class EventDao {

    public Map<String, List<Event>> getEventMapForMonth(String monthYear) {
        Map<String, List<Event>> eventMap = new HashMap<>();
        String sql = "SELECT id, title, date, description, category " +
                     "FROM events WHERE DATE_FORMAT(date, '%Y-%m') = ? " +
                     "ORDER BY date, id";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, monthYear);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Event e = new Event();
                e.setId(rs.getInt("id"));
                e.setTitle(rs.getString("title"));
                e.setDate(rs.getString("date"));
                e.setDescription(rs.getString("description"));
                e.setCategory(rs.getString("category"));

                eventMap.computeIfAbsent(e.getDate(), k -> new ArrayList<>()).add(e);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return eventMap;
    }

    public Event getEventById(int id) {
        String sql = "SELECT id, title, date, description, category FROM events WHERE id = ?";
        Event e = null;
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                e = new Event();
                e.setId(rs.getInt("id"));
                e.setTitle(rs.getString("title"));
                e.setDate(rs.getString("date"));
                e.setDescription(rs.getString("description"));
                e.setCategory(rs.getString("category"));
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return e;
    }

    public void addEvent(Event e) {
        String sql = "INSERT INTO events(title, date, description, category) VALUES(?,?,?,?)";
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, e.getTitle());
            ps.setString(2, e.getDate());
            ps.setString(3, e.getDescription());
            ps.setString(4, e.getCategory());
            ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
    }
}
