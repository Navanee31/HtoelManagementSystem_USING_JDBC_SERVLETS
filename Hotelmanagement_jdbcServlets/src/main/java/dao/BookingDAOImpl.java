package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import factory.ConnectionFactory;
import model.Booking;

public class BookingDAOImpl implements BookingDAO {

    @Override
    public List<Booking> getAllBookings() {
        List<Booking> list = new ArrayList<>();
        String query = "SELECT b.*, r.room_number, r.type AS room_type FROM ROOM_BOOKINGS b " +
                       "JOIN HOTEL_ROOMS r ON b.room_id = r.id ORDER BY b.booking_id DESC";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(query);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Booking booking = new Booking(
                    rs.getInt("booking_id"),
                    rs.getInt("room_id"),
                    rs.getString("customer_name"),
                    rs.getString("customer_email"),
                    rs.getString("check_in"),
                    rs.getString("check_out"),
                    rs.getDouble("total_price"),
                    rs.getString("status")
                );
                booking.setRoomNumber(rs.getString("room_number"));
                booking.setRoomType(rs.getString("room_type"));
                list.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public Booking getBookingById(int id) {
        Booking booking = null;
        String query = "SELECT b.*, r.room_number, r.type AS room_type FROM ROOM_BOOKINGS b " +
                       "JOIN HOTEL_ROOMS r ON b.room_id = r.id WHERE b.booking_id=?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    booking = new Booking(
                        rs.getInt("booking_id"),
                        rs.getInt("room_id"),
                        rs.getString("customer_name"),
                        rs.getString("customer_email"),
                        rs.getString("check_in"),
                        rs.getString("check_out"),
                        rs.getDouble("total_price"),
                        rs.getString("status")
                    );
                    booking.setRoomNumber(rs.getString("room_number"));
                    booking.setRoomType(rs.getString("room_type"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return booking;
    }

    @Override
    public boolean saveBooking(Booking booking) {
        boolean status = false;
        String query = "INSERT INTO ROOM_BOOKINGS(room_id, customer_name, customer_email, check_in, check_out, total_price, status) " +
                       "VALUES(?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setInt(1, booking.getRoomId());
            ps.setString(2, booking.getCustomerName());
            ps.setString(3, booking.getCustomerEmail());
            ps.setString(4, booking.getCheckIn());
            ps.setString(5, booking.getCheckOut());
            ps.setDouble(6, booking.getTotalPrice());
            ps.setString(7, booking.getStatus());
            int rows = ps.executeUpdate();
            if (rows > 0) {
                status = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return status;
    }

    @Override
    public boolean updateBookingStatus(int bookingId, String status) {
        boolean success = false;
        String query = "UPDATE ROOM_BOOKINGS SET status=? WHERE booking_id=?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setString(1, status);
            ps.setInt(2, bookingId);
            int rows = ps.executeUpdate();
            if (rows > 0) {
                success = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return success;
    }
}
