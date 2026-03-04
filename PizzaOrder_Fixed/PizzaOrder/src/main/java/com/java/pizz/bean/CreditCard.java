package com.java.pizz.bean;

import javax.persistence.*;

@Entity
@Table(name = "POS_TBL_CreditCard")
public class CreditCard {

    @Id
    @Column(name = "creditCardNumber", length = 20)
    private String creditCardNumber;

    @Column(name = "validFrom", length = 7)
    private String validFrom;  // MM/YYYY

    @Column(name = "validTo", length = 7)
    private String validTo;

    @Column(name = "balance")
    private double balance;

    @Column(name = "userId", length = 10)
    private String userId;

    public String getCreditCardNumber()          { return creditCardNumber; }
    public void   setCreditCardNumber(String v)  { creditCardNumber = v; }
    public String getValidFrom()                 { return validFrom; }
    public void   setValidFrom(String v)         { validFrom = v; }
    public String getValidTo()                   { return validTo; }
    public void   setValidTo(String v)           { validTo = v; }
    public double getBalance()                   { return balance; }
    public void   setBalance(double v)           { balance = v; }
    public String getUserId()                    { return userId; }
    public void   setUserId(String v)            { userId = v; }
}
