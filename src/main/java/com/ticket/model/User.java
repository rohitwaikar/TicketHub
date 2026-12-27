package com.ticket.model;

public class User {
    private int id;
    private String username;
    private String password;
    private String email;

    public User() {}

    public User(int id, String username, String email, String role) {
        this.id = id;
        this.username = username;
        this.email = email;
        this.role = role;
    }
    private String role;

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    

    public int getId()                     { return id; }
    public void setId(int id)              { this.id = id; }

    public String getUsername()            { return username; }
    public void setUsername(String u)      { this.username = u; }

    public String getPassword()            { return password; }
    public void setPassword(String p)      { this.password = p; }

    public String getEmail()               { return email; }
    public void setEmail(String e)         { this.email = e; }
}
