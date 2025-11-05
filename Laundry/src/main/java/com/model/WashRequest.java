package com.model;


import java.sql.Timestamp;

public class WashRequest {
    private String regNo;
    private int noOfClothes;
    private String token;
    private Timestamp dateSubmitted;
    private Timestamp dateReceived;
    private String status;

    public WashRequest() {
    }

    public WashRequest(String regNo, int noOfClothes, String token, 
                       Timestamp dateSubmitted, Timestamp dateReceived, String status) {
        this.regNo = regNo;
        this.noOfClothes = noOfClothes;
        this.token = token;
        this.dateSubmitted = dateSubmitted;
        this.dateReceived = dateReceived;
        this.status = status;
    }

    public String getRegNo() {
        return regNo;
    }

    public void setRegNo(String regNo) {
        this.regNo = regNo;
    }

    public int getNoOfClothes() {
        return noOfClothes;
    }

    public void setNoOfClothes(int noOfClothes) {
        this.noOfClothes = noOfClothes;
    }

    public String getToken() {
        return token;
    }

    public void setToken(String token) {
        this.token = token;
    }

    public Timestamp getDateSubmitted() {
        return dateSubmitted;
    }

    public void setDateSubmitted(Timestamp dateSubmitted) {
        this.dateSubmitted = dateSubmitted;
    }

    public Timestamp getDateReceived() {
        return dateReceived;
    }

    public void setDateReceived(Timestamp dateReceived) {
        this.dateReceived = dateReceived;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
