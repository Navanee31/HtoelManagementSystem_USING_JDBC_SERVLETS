package dao;

import java.util.List;
import model.Room;

public interface RoomDAO {
    List<Room> getAllRooms();
    List<Room> getRoomsByType(String type);
    List<Room> getAvailableRooms();
    Room getRoomById(int id);
    boolean saveRoom(Room room);
    boolean updateRoom(Room room);
    boolean deleteRoom(int id);
    boolean updateRoomStatus(int id, String status);
}
