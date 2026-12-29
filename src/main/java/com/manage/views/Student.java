package com.manage.views;

public class Student {
    private String id;
    private String name;
    private String depart;
    private String city;
    private String email;
    private String gender;
    private long number;

    public Student(String id, String name, String depart, String city, String email, String gender, long number) {
        this.id = id;
        this.name = name;
        this.depart = depart;
        this.city = city;
        this.email = email;
        this.gender = gender;
        this.number = number;
    }

    // Getters
    public String getId() { return id; }
    public String getName() { return name; }
    public String getDepart() { return depart; }
    public String getCity() { return city; }
    public String getEmail() { return email; }
    public String getGender() { return gender; }
    public long getNumber() { return number; }
}
