package com.example.model;

import java.util.Date;

public class Cart {
    private Integer id;
    private Integer userId;
    private Integer clothesId;
    private Integer quantity;
    private Date createTime;

    // 关联查询字段
    private Clothing clothing;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public Integer getUserId() { return userId; }
    public void setUserId(Integer userId) { this.userId = userId; }

    public Integer getClothesId() { return clothesId; }
    public void setClothesId(Integer clothesId) { this.clothesId = clothesId; }

    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = quantity; }

    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }

    public Clothing getClothing() { return clothing; }
    public void setClothing(Clothing clothing) { this.clothing = clothing; }
}
