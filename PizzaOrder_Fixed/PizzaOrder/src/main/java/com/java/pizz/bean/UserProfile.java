package com.java.pizz.bean;

import javax.persistence.*;
import java.util.Date;

@Entity
@Table(name = "POS_TBL_User_Profile")
public class UserProfile {

    @Id
    @Column(name = "userId", length = 10)
    private String userId;

    @Column(name = "firstName", nullable = false)
    private String firstName;

    @Column(name = "lastName")
    private String lastName;

    @Temporal(TemporalType.DATE)
    @Column(name = "dateOfBirth")
    private Date dateOfBirth;

    @Column(name = "gender", length = 1)
    private String gender;   // M / F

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

    @Column(name = "email", unique = true)
    private String email;

    @Column(name = "phoneNumber", length = 15)
    private String phoneNumber;

    // getters & setters
    public String getUserId()              { return userId; }
    public void   setUserId(String v)      { userId = v; }
    public String getFirstName()           { return firstName; }
    public void   setFirstName(String v)   { firstName = v; }
    public String getLastName()            { return lastName; }
    public void   setLastName(String v)    { lastName = v; }
    public Date   getDateOfBirth()         { return dateOfBirth; }
    public void   setDateOfBirth(Date v)   { dateOfBirth = v; }
    public String getGender()              { return gender; }
    public void   setGender(String v)      { gender = v; }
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
    public String getEmail()               { return email; }
    public void   setEmail(String v)       { email = v; }
    public String getPhoneNumber()         { return phoneNumber; }
    public void   setPhoneNumber(String v) { phoneNumber = v; }
}
