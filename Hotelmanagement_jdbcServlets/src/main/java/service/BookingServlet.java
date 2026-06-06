package service;

import java.io.IOException;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.RoomDAO;
import dao.RoomDAOImpl;
import dao.BookingDAO;
import dao.BookingDAOImpl;
import model.Room;
import model.Booking;

@WebServlet("/book")
public class BookingServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String roomIdStr = request.getParameter("roomId");
        if (roomIdStr == null || roomIdStr.isEmpty()) {
            response.sendRedirect("home");
            return;
        }

        try {
            int roomId = Integer.parseInt(roomIdStr);
            RoomDAO roomDao = new RoomDAOImpl();
            Room room = roomDao.getRoomById(roomId);

            if (room == null || !"Available".equals(room.getStatus())) {
                request.setAttribute("error", "Room is not available for booking.");
                response.sendRedirect("home");
                return;
            }

            request.setAttribute("room", room);
            RequestDispatcher rd = request.getRequestDispatcher("book_room.jsp");
            rd.forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect("home");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String roomIdStr = request.getParameter("roomId");
        String customerName = request.getParameter("customerName");
        String customerEmail = request.getParameter("customerEmail");
        String checkInStr = request.getParameter("checkIn");
        String checkOutStr = request.getParameter("checkOut");

        if (roomIdStr == null || customerName == null || customerEmail == null || checkInStr == null || checkOutStr == null) {
            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("book_room.jsp").forward(request, response);
            return;
        }

        try {
            int roomId = Integer.parseInt(roomIdStr);
            RoomDAO roomDao = new RoomDAOImpl();
            Room room = roomDao.getRoomById(roomId);

            if (room == null || !"Available".equals(room.getStatus())) {
                request.setAttribute("error", "Room is no longer available.");
                request.getRequestDispatcher("rooms.jsp").forward(request, response);
                return;
            }

            LocalDate checkIn = LocalDate.parse(checkInStr);
            LocalDate checkOut = LocalDate.parse(checkOutStr);

            if (checkOut.isBefore(checkIn) || checkOut.isEqual(checkIn)) {
                request.setAttribute("error", "Check-out date must be after check-in date.");
                request.setAttribute("room", room);
                request.getRequestDispatcher("book_room.jsp").forward(request, response);
                return;
            }

            long nights = ChronoUnit.DAYS.between(checkIn, checkOut);
            double totalPrice = nights * room.getPrice();

            Booking booking = new Booking(roomId, customerName, customerEmail, checkInStr, checkOutStr, totalPrice, "Confirmed");
            BookingDAO bookingDao = new BookingDAOImpl();
            
            boolean bookingSaved = bookingDao.saveBooking(booking);
            if (bookingSaved) {
                roomDao.updateRoomStatus(roomId, "Booked");
                
                // Retrieve the saved booking with details (like auto-generated ID and room details)
                // We'll search for the booking in the full list for simplicity since it's the latest
                Booking confirmedBooking = null;
                for (Booking b : bookingDao.getAllBookings()) {
                    if (b.getRoomId() == roomId && b.getCustomerEmail().equals(customerEmail) && b.getCheckIn().equals(checkInStr)) {
                        confirmedBooking = b;
                        break;
                    }
                }
                
                request.setAttribute("booking", confirmedBooking != null ? confirmedBooking : booking);
                request.setAttribute("nights", nights);
                request.setAttribute("room", room);
                request.getRequestDispatcher("booking_success.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Failed to confirm booking. Please try again.");
                request.setAttribute("room", room);
                request.getRequestDispatcher("book_room.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Invalid inputs or system error.");
            response.sendRedirect("home");
        }
    }
}
