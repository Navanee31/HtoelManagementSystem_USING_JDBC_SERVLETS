package model;

public class Booking {
    private int bookingId;
    private int roomId;
    private String roomNumber; // helper field
    private String roomType;   // helper field
    private String customerName;
    private String customerEmail;
    private String checkIn;
    private String checkOut;
    private double totalPrice;
    private String status; // 'Confirmed', 'Cancelled', 'Checked-In', 'Checked-Out'

    public Booking() {
    }

    public Booking(int bookingId, int roomId, String customerName, String customerEmail, String checkIn, String checkOut, double totalPrice, String status) {
        this.bookingId = bookingId;
        this.roomId = roomId;
        this.customerName = customerName;
        this.customerEmail = customerEmail;
        this.checkIn = checkIn;
        this.checkOut = checkOut;
        this.totalPrice = totalPrice;
        this.status = status;
    }

    public Booking(int roomId, String customerName, String customerEmail, String checkIn, String checkOut, double totalPrice, String status) {
        this.roomId = roomId;
        this.customerName = customerName;
        this.customerEmail = customerEmail;
        this.checkIn = checkIn;
        this.checkOut = checkOut;
        this.totalPrice = totalPrice;
        this.status = status;
    }

    public int getBookingId() {
        return bookingId;
    }

    public void setBookingId(int bookingId) {
        this.bookingId = bookingId;
    }

    public int getRoomId() {
        return roomId;
    }

    public void setRoomId(int roomId) {
        this.roomId = roomId;
    }

    public String getRoomNumber() {
        return roomNumber;
    }

    public void setRoomNumber(String roomNumber) {
        this.roomNumber = roomNumber;
    }

    public String getRoomType() {
        return roomType;
    }

    public void setRoomType(String roomType) {
        this.roomType = roomType;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getCustomerEmail() {
        return customerEmail;
    }

    public void setCustomerEmail(String customerEmail) {
        this.customerEmail = customerEmail;
    }

    public String getCheckIn() {
        return checkIn;
    }

    public void setCheckIn(String checkIn) {
        this.checkIn = checkIn;
    }

    public String getCheckOut() {
        return checkOut;
    }

    public void setCheckOut(String checkOut) {
        this.checkOut = checkOut;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "Booking [bookingId=" + bookingId + ", roomId=" + roomId + ", roomNumber=" + roomNumber + ", roomType="
                + roomType + ", customerName=" + customerName + ", customerEmail=" + customerEmail + ", checkIn="
                + checkIn + ", checkOut=" + checkOut + ", totalPrice=" + totalPrice + ", status=" + status + "]";
    }
}
