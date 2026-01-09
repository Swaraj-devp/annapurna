package com.riyality.entity;

import javax.persistence.*;

@Entity
@Table(name = "menus")
public class Menus {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(name = "menu_name", nullable = false)
    private String menuName;

    @Column(name = "menu_rate", nullable = false)
    private double menuRate;

   /* @ManyToOne
    @JoinColumn(name = "hotel_id", nullable = false) // Assuming `hotel_id` is the foreign key
    private Hotel hotel;*/

    // Constructors, getters, and setters
    public Menus() {}

    public Menus(String menuName, double menuRate) {
        this.menuName = menuName;
        this.menuRate = menuRate;
      /*  this.hotel = hotel;*/
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getMenuName() {
        return menuName;
    }

    public void setMenuName(String menuName) {
        this.menuName = menuName;
    }

    public double getMenuRate() {
        return menuRate;
    }

    public void setMenuRate(double menuRate) {
        this.menuRate = menuRate;
    }

  /*  public Hotel getHotel() {
        return hotel;
    }

    public void setHotel(Hotel hotel) {
        this.hotel = hotel;
    }*/
}
