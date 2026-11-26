package org.example.model;


public class User {
    protected int id;
    protected String name;
    protected String email;
    protected String country; //Por quê país, e no caso de alguém possuir dupla nacionalidade, não seria melhor arraylist??

    public User() {
    }

    public User(String name, String email, String country) {
        super();
        this.name = name;
        this.email = email;
        this.country = country;
    }

    public User (int id, String name, String email, String country) {
        super();
        this.id = id;
        this.name = name;
        this.email = email;
        this.country = country;
    }

    public int getId(){
        return id;
    }
    public int setId(int id){
        return id;
    }
    public String getName(){
        return name;
    }
    public void setName(){
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail (String email){
        this.email = email;
    }

    public String getCountry() {
        return country;
    }

    public void setCountry(String country) {
        this.country = country;
    }
}

//TPC
// tarefa classe transporte e criar 3 subclasses que vão herdar dessa classe transporte