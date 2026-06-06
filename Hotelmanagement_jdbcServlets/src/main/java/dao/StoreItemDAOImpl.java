package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import factory.ConnectionFactory;
import model.StoreItem;

public class StoreItemDAOImpl implements StoreItemDAO {

	@Override
	public List<StoreItem> getAllItems() {
		List<StoreItem> list = new ArrayList<>();
		String query = "SELECT * FROM STORE_ITEMS";
		try (Connection con = ConnectionFactory.getConnection();
				PreparedStatement ps = con.prepareStatement(query);
				ResultSet rs = ps.executeQuery()) {
			while (rs.next()) {
				list.add(new StoreItem(rs.getInt("id"), rs.getString("name"), rs.getInt("stock"), rs.getDouble("price"),
						rs.getString("type"), rs.getString("image_url")));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public List<StoreItem> getItemsByType(String type) {
		List<StoreItem> list = new ArrayList<>();
		String query = "SELECT * FROM STORE_ITEMS WHERE type=?";
		try (Connection con = ConnectionFactory.getConnection(); PreparedStatement ps = con.prepareStatement(query)) {
			ps.setString(1, type);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					list.add(new StoreItem(rs.getInt("id"), rs.getString("name"), rs.getInt("stock"),
							rs.getDouble("price"), rs.getString("type"), rs.getString("image_url")));
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}

	@Override
	public StoreItem getItemById(int id) {
		StoreItem item = null;
		String query = "SELECT * FROM STORE_ITEMS WHERE id=?";
		try (Connection con = ConnectionFactory.getConnection(); PreparedStatement ps = con.prepareStatement(query)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					item = new StoreItem(rs.getInt("id"), rs.getString("name"), rs.getInt("stock"),
							rs.getDouble("price"), rs.getString("type"), rs.getString("image_url"));
				}
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return item;
	}

	@Override
	public boolean saveItem(StoreItem item) {
		boolean status = false;
		String query = "INSERT INTO STORE_ITEMS(name, stock, price, type, image_url) VALUES(?, ?, ?, ?, ?)";
		try (Connection con = ConnectionFactory.getConnection(); PreparedStatement ps = con.prepareStatement(query)) {
			ps.setString(1, item.getName());
			ps.setInt(2, item.getStock());
			ps.setDouble(3, item.getPrice());
			ps.setString(4, item.getType());
			ps.setString(5, item.getImageUrl());
			int rows = ps.executeUpdate();
			if (rows > 0)
				status = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return status;
	}

	@Override
	public boolean updateItem(StoreItem item) {
		boolean status = false;
		String query = "UPDATE STORE_ITEMS SET name=?, stock=?, price=?, type=?, image_url=? WHERE id=?";
		try (Connection con = ConnectionFactory.getConnection(); PreparedStatement ps = con.prepareStatement(query)) {
			ps.setString(1, item.getName());
			ps.setInt(2, item.getStock());
			ps.setDouble(3, item.getPrice());
			ps.setString(4, item.getType());
			ps.setString(5, item.getImageUrl());
			ps.setInt(6, item.getId());
			int rows = ps.executeUpdate();
			if (rows > 0)
				status = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return status;
	}

	@Override
	public boolean deleteItem(int id) {
		boolean status = false;
		String query = "DELETE FROM STORE_ITEMS WHERE id=?";
		try (Connection con = ConnectionFactory.getConnection(); PreparedStatement ps = con.prepareStatement(query)) {
			ps.setInt(1, id);
			int rows = ps.executeUpdate();
			if (rows > 0)
				status = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return status;
	}

	@Override
	public boolean updateStock(int id, int stock) {
		boolean status = false;
		String query = "UPDATE STORE_ITEMS SET stock=? WHERE id=?";
		try (Connection con = ConnectionFactory.getConnection(); PreparedStatement ps = con.prepareStatement(query)) {
			ps.setInt(1, stock);
			ps.setInt(2, id);
			int rows = ps.executeUpdate();
			if (rows > 0)
				status = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return status;
	}
}
