package com.java.pizz.bean;

import javax.persistence.*;

@Entity
@Table(name = "POS_TBL_Food")
public class FoodItem {

    @Id
    @Column(name = "foodId", length = 10)
    private String foodId;

    @Column(name = "foodName", nullable = false)
    private String foodName;

    @Column(name = "foodType", length = 10)
    private String foodType;   // Veg / Non-Veg

    @Column(name = "foodSize", length = 10)
    private String foodSize;   // Small / Medium / Large

    @Column(name = "quantity")
    private int quantity;

    @Column(name = "price")
    private double price;

    public String getFoodId()           { return foodId; }
    public void   setFoodId(String v)   { foodId = v; }
    public String getFoodName()         { return foodName; }
    public void   setFoodName(String v) { foodName = v; }
    public String getFoodType()         { return foodType; }
    public void   setFoodType(String v) { foodType = v; }
    public String getFoodSize()         { return foodSize; }
    public void   setFoodSize(String v) { foodSize = v; }
    public int    getQuantity()         { return quantity; }
    public void   setQuantity(int v)    { quantity = v; }
    public double getPrice()            { return price; }
    public void   setPrice(double v)    { price = v; }
}
