package com.java.pizz.bean;

import javax.persistence.*;

@Entity
@Table(name = "POS_TBL_PizzaStore")
public class PizzaStore {

    @Id
    @Column(name = "storeId", length = 10)
    private String storeId;

    @Column(name = "storeName", nullable = false)
    private String storeName;

    @Column(name = "addressLine1")
    private String addressLine1;

    @Column(name = "addressLine2")
    private String addressLine2;

    @Column(name = "city")
    private String city;

    @Column(name = "state")
    private String state;

    @Column(name = "zipCode", length = 10)
    private String zipCode;

    public String getStoreId()             { return storeId; }
    public void   setStoreId(String v)     { storeId = v; }
    public String getStoreName()           { return storeName; }
    public void   setStoreName(String v)   { storeName = v; }
    public String getAddressLine1()        { return addressLine1; }
    public void   setAddressLine1(String v){ addressLine1 = v; }
    public String getAddressLine2()        { return addressLine2; }
    public void   setAddressLine2(String v){ addressLine2 = v; }
    public String getCity()                { return city; }
    public void   setCity(String v)        { city = v; }
    public String getState()               { return state; }
    public void   setState(String v)       { state = v; }
    public String getZipCode()             { return zipCode; }
    public void   setZipCode(String v)     { zipCode = v; }
}
