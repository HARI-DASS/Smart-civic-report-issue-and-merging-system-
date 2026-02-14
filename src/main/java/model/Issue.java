package model;

import java.sql.Date;

public class Issue {
    private int id;
    private String category;
    private String title;
    private String place;
    private String district;
    private String status;
    private Date createdAt;

    public Issue(int id, String category, String title, String place, String district, String status, Date createdAt) {
        this.id = id;
        this.category = category;
        this.title = title;
        this.place = place;
        this.district = district;
        this.status = status;
        this.createdAt = createdAt;
    }

    public int getId() { return id; }
    public String getCategory() { return category; }
    public String getTitle() { return title; }
    public String getPlace() { return place; }
    public String getDistrict() { return district; }
    public String getStatus() { return status; }
    public Date getCreatedAt() { return createdAt; }
}
