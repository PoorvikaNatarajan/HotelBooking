
<%@ page import="in.kce.wad.model.Booking" %>
<%@ page import="in.kce.wad.dao.BookingDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Date" %>

<%
    BookingDAO dao = new BookingDAO();

    List<Booking> bookings = dao.getAllBookings();
%>

<html>
<head>
    <title>Booking Details</title>
</head>
<body>

<h2>Hotel Booking Details</h2>

<table border="1" cellpadding="10">

    <tr>
        <th>ID</th>
        <th>Guest Name</th>
        <th>Room Type</th>
        <th>Nights</th>
        <th>Rate</th>
        <th>Amount</th>
        <th>Action</th>
    </tr>

    <%
        for (Booking b : bookings) {
    %>

    <tr>
        <td><%= b.getId() %></td>
        <td><%= b.getGuestName() %></td>
        <td><%= b.getRoomType() %></td>
        <td><%= b.getNights() %></td>
        <td><%= b.getRate() %></td>
        <td><%= b.getNights() * b.getRate() %></td>

        <td>
            <a href="delete.jsp?id=<%= b.getId() %>">
                Delete
            </a>
        </td>
    </tr>

    <%
        }
    %>

</table>

<br>

<a href="add.html">Add New Booking</a>

<hr>

<footer>
    Register Number: 721225ITDA31
    <br>
    Server Time: <%= new Date() %>
</footer>

</body>
</html>
