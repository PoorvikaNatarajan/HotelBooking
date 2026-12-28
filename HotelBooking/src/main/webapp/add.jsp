
<%@ page errorPage="error.jsp" %>
<%@ page import="in.kce.wad.model.Booking" %>
<%@ page import="in.kce.wad.dao.BookingDAO" %>
<%@ page import="java.util.Date" %>

<%
    String guestName = request.getParameter("guestName");
    String roomType = request.getParameter("roomType");

    int nights = Integer.parseInt(
        request.getParameter("nights"));

    double rate = Double.parseDouble(
        request.getParameter("rate"));

    Booking b = new Booking();

    b.setGuestName(guestName);
    b.setRoomType(roomType);
    b.setNights(nights);
    b.setRate(rate);

    BookingDAO dao = new BookingDAO();

    dao.insertBooking(b);
%>

<html>
<body>

<h2>Record saved successfully!</h2>

<a href="list.jsp">View All Bookings</a>

<hr>

<footer>
    Register Number: 721225ITDA31
    <br>
    Server Time: <%= new Date() %>
</footer>

</body>
</html>
