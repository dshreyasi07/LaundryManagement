package com.model;


public class Student {
    private String regNo;
    private String name;
    private String studentsBlock;
    private int washRemaining;
    private String password;

    public Student() {
    }

    public Student(String regNo, String name, String studentsBlock, int washRemaining, String password) {
        this.regNo = regNo;
        this.name = name;
        this.studentsBlock = studentsBlock;
        this.washRemaining = washRemaining;
        this.password = password;
    }

    public String getRegNo() {
        return regNo;
    }

    public void setRegNo(String regNo) {
        this.regNo = regNo;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getStudentsBlock() {
        return studentsBlock;
    }

    public void setStudentsBlock(String studentsBlock) {
        this.studentsBlock = studentsBlock;
    }

    public int getWashRemaining() {
        return washRemaining;
    }

    public void setWashRemaining(int washRemaining) {
        this.washRemaining = washRemaining;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}

