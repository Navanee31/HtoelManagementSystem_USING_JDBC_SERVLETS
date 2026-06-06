package service;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.RoomDAO;
import dao.RoomDAOImpl;
import dao.BookingDAO;
import dao.BookingDAOImpl;
import model.Room;
import model.Booking;

@WebServlet("/admin")
public class AdminDashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("admin") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        RoomDAO roomDao = new RoomDAOImpl();
        BookingDAO bookingDao = new BookingDAOImpl();

        List<Room> rooms = roomDao.getAllRooms();
        List<Booking> bookings = bookingDao.getAllBookings();

        request.setAttribute("rooms", rooms);
        request.setAttribute("bookings", bookings);
        
        RequestDispatcher rd = request.getRequestDispatcher("admin_dashboard.jsp");
        rd.forward(request, response);
    }
}
