package dao;

import java.util.List;
import model.Booking;

public interface BookingDAO {
    List<Booking> getAllBookings();
    Booking getBookingById(int id);
    boolean saveBooking(Booking booking);
    boolean updateBookingStatus(int bookingId, String status);
}
