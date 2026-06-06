package model;

public class StoreItem {
	private int id;
	private String name;
	private int stock;
	private double price;
	private String type; // 'Game' or 'Accessory'
	private String imageUrl;

	public StoreItem() {
	}

	public StoreItem(int id, String name, int stock, double price, String type, String imageUrl) {
		this.id = id;
		this.name = name;
		this.stock = stock;
		this.price = price;
		this.type = type;
		this.imageUrl = imageUrl;
	}

	public StoreItem(String name, int stock, double price, String type, String imageUrl) {
		this.name = name;
		this.stock = stock;
		this.price = price;
		this.type = type;
		this.imageUrl = imageUrl;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public int getStock() {
		return stock;
	}

	public void setStock(int stock) {
		this.stock = stock;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	public String getType() {
		return type;
	}

	public void setType(String type) {
		this.type = type;
	}

	public String getImageUrl() {
		return imageUrl;
	}

	public void setImageUrl(String imageUrl) {
		this.imageUrl = imageUrl;
	}

	@Override
	public String toString() {
		return "StoreItem [id=" + id + ", name=" + name + ", stock=" + stock + ", price=" + price + ", type=" + type
				+ ", imageUrl=" + imageUrl + "]";
	}
}