package model;

public class Account {
    private final int id;
    private final String fullName;
    private final String email;
    private final String role;
    private final String passwordHash;
    public Account(int id, String fullName, String email, String role, String passwordHash) {
        this.id=id; this.fullName=fullName; this.email=email; this.role=role; this.passwordHash=passwordHash;
    }
    public int getId(){ return id; }
    public String getFullName(){ return fullName; }
    public String getEmail(){ return email; }
    public String getRole(){ return role; }
    public String getPasswordHash(){ return passwordHash; }
}
