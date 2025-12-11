package com.calendarapp.model;

import java.io.Serializable;

public class Event implements Serializable {
    private int id;
    private String title;
    private String date;        // yyyy-MM-dd
    private String description;
    private String category;

    public Event() {}

    public Event(int id, String title, String date, String description, String category) {
        this.id = id;
        this.title = title;
        this.date = date;
        this.description = description;
        this.category = category;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
}
