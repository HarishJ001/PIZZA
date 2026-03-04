package com.java.pizz.bean;

import javax.persistence.*;

@Entity
@Table(name = "POS_TBL_Order")
public class PizzaOrder {

    @Id
    @Column(name = "orderId", length = 10)
    private String orderId;

    @Column(name = "userId", length = 10)
    private String userId;

    @Column(name = "storeId", length = 10)
    private String storeId;

    @Column(name = "totalPrice")
    private double totalPrice;

    @Column(name = "orderStatus", length = 20)
    private String orderStatus;  // Pending / Confirmed / Delivered / Cancelled

    @Column(name = "shippingAddress")
    private String shippingAddress;

    @Column(name = "shippingCity")
    private String shippingCity;

    @Column(name = "shippingZip", length = 10)
    private String shippingZip;

    @Column(name = "creditCardNumber", length = 20)
    private String creditCardNumber;

    public String getOrderId()               { return orderId; }
    public void   setOrderId(String v)       { orderId = v; }
    public String getUserId()                { return userId; }
    public void   setUserId(String v)        { userId = v; }
    public String getStoreId()               { return storeId; }
    public void   setStoreId(String v)       { storeId = v; }
    public double getTotalPrice()            { return totalPrice; }
    public void   setTotalPrice(double v)    { totalPrice = v; }
    public String getOrderStatus()           { return orderStatus; }
    public void   setOrderStatus(String v)   { orderStatus = v; }
    public String getShippingAddress()       { return shippingAddress; }
    public void   setShippingAddress(String v){ shippingAddress = v; }
    public String getShippingCity()          { return shippingCity; }
    public void   setShippingCity(String v)  { shippingCity = v; }
    public String getShippingZip()           { return shippingZip; }
    public void   setShippingZip(String v)   { shippingZip = v; }
    public String getCreditCardNumber()      { return creditCardNumber; }
    public void   setCreditCardNumber(String v){ creditCardNumber = v; }
}
