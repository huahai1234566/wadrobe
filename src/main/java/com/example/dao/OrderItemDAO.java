package com.example.dao;

import com.example.model.OrderItem;
import com.example.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class OrderItemDAO {

    public boolean insert(OrderItem item) {
        String sql = "INSERT INTO t_order_item (order_id, clothes_id, cloth_name, image, price, quantity) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, item.getOrderId());
            ps.setInt(2, item.getClothesId());
            ps.setString(3, item.getClothName());
            ps.setString(4, item.getImage());
            ps.setDouble(5, item.getPrice());
            ps.setInt(6, item.getQuantity());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<OrderItem> findByOrderId(Integer orderId) {
        String sql = "SELECT * FROM t_order_item WHERE order_id = ?";
        List<OrderItem> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem item = new OrderItem();
                    item.setId(rs.getInt("id"));
                    item.setOrderId(rs.getInt("order_id"));
                    item.setClothesId(rs.getInt("clothes_id"));
                    item.setClothName(rs.getString("cloth_name"));
                    item.setImage(rs.getString("image"));
                    item.setPrice(rs.getDouble("price"));
                    item.setQuantity(rs.getInt("quantity"));
                    list.add(item);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
