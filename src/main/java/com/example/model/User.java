package com.example.model;

import java.util.Date;

public class User {

    /** 管理员角色 */
    public static final int ROLE_ADMIN = 1;
    /** 普通用户角色 */
    public static final int ROLE_USER = 2;

    private Integer id;
    private String username;
    private String studentId;
    private String password;
    private String phone;
    private String address;
    private Integer role;
    private Date createTime;
    private Date updateTime;

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getStudentId() { return studentId; }
    public void setStudentId(String studentId) { this.studentId = studentId; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public Integer getRole() { return role; }
    public void setRole(Integer role) { this.role = role; }

    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }

    public Date getUpdateTime() { return updateTime; }
    public void setUpdateTime(Date updateTime) { this.updateTime = updateTime; }

    public boolean isAdmin() {
        return role != null && role == ROLE_ADMIN;
    }

    public boolean isNormalUser() {
        return role != null && role == ROLE_USER;
    }
}
