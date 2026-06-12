package com.example.model;

import java.util.Date;

public class Clothing {
    private Integer id;
    private String clothName;
    private String image;
    private Integer typeId;
    private String style;
    private String size;
    private Double price;
    private Date createTime;
    private Date updateTime;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getClothName() { return clothName; }
    public void setClothName(String clothName) { this.clothName = clothName; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public Integer getTypeId() { return typeId; }
    public void setTypeId(Integer typeId) { this.typeId = typeId; }

    public String getStyle() { return style; }
    public void setStyle(String style) { this.style = style; }

    public String getSize() { return size; }
    public void setSize(String size) { this.size = size; }

    public Double getPrice() { return price; }
    public void setPrice(Double price) { this.price = price; }

    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }

    public Date getUpdateTime() { return updateTime; }
    public void setUpdateTime(Date updateTime) { this.updateTime = updateTime; }
}
