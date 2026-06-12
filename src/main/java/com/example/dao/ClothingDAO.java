package com.example.dao;

import com.example.model.Clothing;
import com.example.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClothingDAO {

    private Clothing mapRow(ResultSet rs) throws SQLException {
        Clothing c = new Clothing();
        c.setId(rs.getInt("id"));
        c.setClothName(rs.getString("cloth_name"));
        c.setImage(rs.getString("image"));
        c.setTypeId(rs.getInt("type_id"));
        c.setStyle(rs.getString("style"));
        c.setSize(rs.getString("size"));
        c.setPrice(rs.getDouble("price"));
        c.setCreateTime(rs.getTimestamp("create_time"));
        c.setUpdateTime(rs.getTimestamp("update_time"));
        return c;
    }

    public List<Clothing> findAll() {
        String sql = "SELECT * FROM t_clothes ORDER BY id DESC";
        List<Clothing> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Clothing> findByFilter(Integer typeId, String style, String keyword) {
        StringBuilder sql = new StringBuilder("SELECT * FROM t_clothes WHERE 1=1");
        List<Object> params = new ArrayList<>();
        if (typeId != null) {
            sql.append(" AND type_id = ?");
            params.add(typeId);
        }
        if (style != null && !style.isEmpty()) {
            sql.append(" AND style = ?");
            params.add(style);
        }
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND cloth_name LIKE ?");
            params.add("%" + keyword.trim() + "%");
        }
        sql.append(" ORDER BY id DESC");

        List<Clothing> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) ps.setObject(i + 1, params.get(i));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Clothing findById(Integer id) {
        String sql = "SELECT * FROM t_clothes WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Integer insert(Clothing c) {
        String sql = "INSERT INTO t_clothes (cloth_name, image, type_id, style, size, price) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, c.getClothName());
            ps.setString(2, c.getImage());
            ps.setInt(3, c.getTypeId());
            ps.setString(4, c.getStyle());
            ps.setString(5, c.getSize());
            ps.setDouble(6, c.getPrice());
            ps.executeUpdate();
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean update(Clothing c) {
        String sql = "UPDATE t_clothes SET cloth_name = ?, image = ?, type_id = ?, style = ?, size = ?, price = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, c.getClothName());
            ps.setString(2, c.getImage());
            ps.setInt(3, c.getTypeId());
            ps.setString(4, c.getStyle());
            ps.setString(5, c.getSize());
            ps.setDouble(6, c.getPrice());
            ps.setInt(7, c.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean delete(Integer id) {
        String sql = "DELETE FROM t_clothes WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
