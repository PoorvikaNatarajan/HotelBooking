
package in.kce.wad.dao;

import java.sql.*;
import java.util.*;

import in.kce.wad.model.Booking;
import in.kce.wad.util.DBUtil;

public class BookingDAO {

    // Insert booking
    public void insertBooking(Booking b) throws Exception {

        Connection con = DBUtil.getConnection();

        String sql = "INSERT INTO HOTEL_BOOKING " +
                     "(GUEST_NAME, ROOM_TYPE, NIGHTS, RATE) " +
                     "VALUES (?, ?, ?, ?)";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, b.getGuestName());
        ps.setString(2, b.getRoomType());
        ps.setInt(3, b.getNights());
        ps.setDouble(4, b.getRate());

        ps.executeUpdate();

        ps.close();
        con.close();
    }

    // Display all bookings
    public List<Booking> getAllBookings() throws Exception {

        List<Booking> list = new ArrayList<>();

        Connection con = DBUtil.getConnection();

        String sql = "SELECT * FROM HOTEL_BOOKING ORDER BY ID";

        PreparedStatement ps = con.prepareStatement(sql);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            Booking b = new Booking();

            b.setId(rs.getInt("ID"));
            b.setGuestName(rs.getString("GUEST_NAME"));
            b.setRoomType(rs.getString("ROOM_TYPE"));
            b.setNights(rs.getInt("NIGHTS"));
            b.setRate(rs.getDouble("RATE"));

            list.add(b);
        }

        rs.close();
        ps.close();
        con.close();

        return list;
    }

    // Delete booking
    public void deleteBooking(int id) throws Exception {

        Connection con = DBUtil.getConnection();

        String sql = "DELETE FROM HOTEL_BOOKING WHERE ID = ?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        ps.executeUpdate();

        ps.close();
        con.close();
    }
}
