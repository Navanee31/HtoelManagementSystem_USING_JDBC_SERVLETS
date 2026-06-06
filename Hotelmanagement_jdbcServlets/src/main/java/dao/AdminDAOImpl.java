package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import factory.ConnectionFactory;
import model.Admin;

public class AdminDAOImpl implements AdminDAO {

    @Override
    public boolean validate(Admin admin) {
        boolean status = false;
        String query = "SELECT * FROM ADMIN_USERS WHERE username=? AND password=?";
        try (Connection con = ConnectionFactory.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {
            ps.setString(1, admin.getUsername());
            ps.setString(2, admin.getPassword());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    status = true;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return status;
    }
}
