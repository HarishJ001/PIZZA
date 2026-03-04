package com.java.pizz.bean;

import javax.persistence.*;

@Entity
@Table(name = "POS_TBL_Cart")
public class Cart {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "cartId")
    private int cartId;

    @Column(name = "userId", length = 10)
    private String userId;

    @Column(name = "foodId", length = 10)
    private String foodId;

    @Column(name = "quantity")
    private int quantity;

    @Column(name = "cost")
    private double cost;

    public int    getCartId()          { return cartId; }
    public void   setCartId(int v)     { cartId = v; }
    public String getUserId()          { return userId; }
    public void   setUserId(String v)  { userId = v; }
    public String getFoodId()          { return foodId; }
    public void   setFoodId(String v)  { foodId = v; }
    public int    getQuantity()        { return quantity; }
    public void   setQuantity(int v)   { quantity = v; }
    public double getCost()            { return cost; }
    public void   setCost(double v)    { cost = v; }
}
