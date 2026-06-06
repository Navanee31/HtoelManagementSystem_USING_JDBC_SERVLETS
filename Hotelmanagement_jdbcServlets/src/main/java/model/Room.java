package model;

public class Room {
    private int id;
    private String roomNumber;
    private String type; // 'Standard', 'Deluxe', 'Suite'
    private double price; // Price per night
    private String status; // 'Available', 'Booked', 'Maintenance'
    private String imageUrl;
    private String description;

    public Room() {
    }

    public Room(int id, String roomNumber, String type, double price, String status, String imageUrl, String description) {
        this.id = id;
        this.roomNumber = roomNumber;
        this.type = type;
        this.price = price;
        this.status = status;
        this.imageUrl = imageUrl;
        this.description = description;
    }

    public Room(String roomNumber, String type, double price, String status, String imageUrl, String description) {
        this.roomNumber = roomNumber;
        this.type = type;
        this.price = price;
        this.status = status;
        this.imageUrl = imageUrl;
        this.description = description;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getRoomNumber() {
        return roomNumber;
    }

    public void setRoomNumber(String roomNumber) {
        this.roomNumber = roomNumber;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    @Override
    public String toString() {
        return "Room [id=" + id + ", roomNumber=" + roomNumber + ", type=" + type + ", price=" + price + ", status="
                + status + ", imageUrl=" + imageUrl + ", description=" + description + "]";
    }
}
