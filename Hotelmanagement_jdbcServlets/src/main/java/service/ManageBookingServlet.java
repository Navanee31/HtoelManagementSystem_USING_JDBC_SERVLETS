package service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.BookingDAO;
import dao.BookingDAOImpl;
import dao.RoomDAO;
import dao.RoomDAOImpl;
import model.Booking;

@WebServlet("/manageBooking")
public class ManageBookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("admin") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        String bookingIdStr = request.getParameter("id");

        if (action != null && bookingIdStr != null) {
            try {
                int bookingId = Integer.parseInt(bookingIdStr);
                BookingDAO bookingDao = new BookingDAOImpl();
                RoomDAO roomDao = new RoomDAOImpl();
                
                Booking booking = bookingDao.getBookingById(bookingId);
                
                if (booking != null) {
                    if ("cancel".equals(action)) {
                        bookingDao.updateBookingStatus(bookingId, "Cancelled");
                        roomDao.updateRoomStatus(booking.getRoomId(), "Available");
                    } else if ("checkin".equals(action)) {
                        bookingDao.updateBookingStatus(bookingId, "Checked-In");
                    } else if ("checkout".equals(action)) {
                        bookingDao.updateBookingStatus(bookingId, "Checked-Out");
                        roomDao.updateRoomStatus(booking.getRoomId(), "Available");
                    }
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect("admin");
    }
}
