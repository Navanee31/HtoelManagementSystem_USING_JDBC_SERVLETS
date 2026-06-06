package dao;

import java.util.List;

import model.StoreItem;

public interface StoreItemDAO {
    List<StoreItem> getAllItems();
    List<StoreItem> getItemsByType(String type);
    StoreItem getItemById(int id);
    boolean saveItem(StoreItem item);
    boolean updateItem(StoreItem item);
    boolean deleteItem(int id);
    boolean updateStock(int id, int stock);
}
