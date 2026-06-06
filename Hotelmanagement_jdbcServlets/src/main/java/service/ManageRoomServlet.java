package service;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.RoomDAO;
import dao.RoomDAOImpl;
import model.Room;

@WebServlet("/manageRoom")
public class ManageRoomServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("admin") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        RoomDAO dao = new RoomDAOImpl();

        if ("save".equals(action)) {
            Room room = new Room();
            room.setRoomNumber(request.getParameter("roomNumber"));
            room.setType(request.getParameter("type"));
            room.setPrice(Double.parseDouble(request.getParameter("price")));
            room.setStatus(request.getParameter("status"));
            room.setImageUrl(request.getParameter("imageUrl"));
            room.setDescription(request.getParameter("description"));
            dao.saveRoom(room);
        } else if ("update".equals(action)) {
            Room room = new Room();
            room.setId(Integer.parseInt(request.getParameter("id")));
            room.setRoomNumber(request.getParameter("roomNumber"));
            room.setType(request.getParameter("type"));
            room.setPrice(Double.parseDouble(request.getParameter("price")));
            room.setStatus(request.getParameter("status"));
            room.setImageUrl(request.getParameter("imageUrl"));
            room.setDescription(request.getParameter("description"));
            dao.updateRoom(room);
        }

        response.sendRedirect("admin");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        if (session.getAttribute("admin") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        RoomDAO dao = new RoomDAOImpl();

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.deleteRoom(id);
        }

        response.sendRedirect("admin");
    }
}
