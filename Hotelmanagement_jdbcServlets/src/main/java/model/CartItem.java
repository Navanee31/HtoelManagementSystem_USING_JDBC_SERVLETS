package model;

public class CartItem {
    private StoreItem item;
    private int quantity;

    public CartItem() {}

    public CartItem(StoreItem item, int quantity) {
        this.item = item;
        this.quantity = quantity;
    }

    public StoreItem getItem() { return item; }
    public void setItem(StoreItem item) { this.item = item; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
}
