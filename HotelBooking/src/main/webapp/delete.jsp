
<%@ page import="in.kce.wad.dao.BookingDAO" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    BookingDAO dao = new BookingDAO();

    dao.deleteBooking(id);

    response.sendRedirect("list.jsp");
%>
