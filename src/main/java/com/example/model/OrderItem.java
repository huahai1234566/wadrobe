package com.example.model;

public class OrderItem {
    private Integer id;
    private Integer orderId;
    private Integer clothesId;
    private String clothName;
    private String image;
    private Double price;
    private Integer quantity;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public Integer getOrderId() { return orderId; }
    public void setOrderId(Integer orderId) { this.orderId = orderId; }

    public Integer getClothesId() { return clothesId; }
    public void setClothesId(Integer clothesId) { this.clothesId = clothesId; }

    public String getClothName() { return clothName; }
    public void setClothName(String clothName) { this.clothName = clothName; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public Double getPrice() { return price; }
    public void setPrice(Double price) { this.price = price; }

    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = quantity; }
}
