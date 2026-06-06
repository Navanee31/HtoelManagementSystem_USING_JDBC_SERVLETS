package service;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.RoomDAO;
import dao.RoomDAOImpl;
import model.Room;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        RoomDAO dao = new RoomDAOImpl();
        List<Room> standardRooms = dao.getRoomsByType("Standard");
        List<Room> deluxeRooms = dao.getRoomsByType("Deluxe");
        List<Room> suites = dao.getRoomsByType("Suite");
        
        request.setAttribute("standardRooms", standardRooms);
        request.setAttribute("deluxeRooms", deluxeRooms);
        request.setAttribute("suites", suites);
        
        RequestDispatcher rd = request.getRequestDispatcher("rooms.jsp");
        rd.forward(request, response);
    }
}