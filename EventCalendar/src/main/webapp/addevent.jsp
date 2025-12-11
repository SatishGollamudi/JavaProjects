<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Add Event</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h2>Add Event</h2>
        <form action="/EventCalendar-1.0/admin/add" method="post">

            <div class="form-group">
                <label for="title">Title:</label>
                <input type="text" id="title" name="title" required />
            </div>

            <div class="form-group">
                <label for="date">Date (yyyy-MM-dd):</label>
                <input type="date" id="date" name="date" required />
            </div>

            <div class="form-group">
                <label for="category">Category:</label>
                <select id="category" name="category" required>
                    <option value="">Select category</option>
                    <option value="Religious">Religious</option>
                    <option value="Cultural">Cultural</option>
                    <option value="Workshop">Workshop</option>
                </select>
            </div>

            <div class="form-group">
                <label for="description">Description:</label>
                <textarea id="description" name="description" rows="4"></textarea>
            </div>

            <div class="form-actions">
                <button type="submit">Save</button>
                <a href="calendar"><button type="button">Cancel</button></a>
            </div>
        </form>
    </div>
</body>
</html>
