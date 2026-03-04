package com.java.pizz.bean;

import javax.persistence.*;

@Entity
@Table(name = "POS_TBL_User_Credentials")
public class UserCredentials {

    @Id
    @Column(name = "userId", length = 10)
    private String userId;

    @Column(name = "password", nullable = false)
    private String password;

    @Column(name = "userType", length = 1)
    private String userType;   // A=Admin  C=Customer

    @Column(name = "loginStatus")
    private int loginStatus;   // 0=logged-out  1=logged-in

    public String getUserId()            { return userId; }
    public void   setUserId(String v)    { userId = v; }
    public String getPassword()          { return password; }
    public void   setPassword(String v)  { password = v; }
    public String getUserType()          { return userType; }
    public void   setUserType(String v)  { userType = v; }
    public int    getLoginStatus()       { return loginStatus; }
    public void   setLoginStatus(int v)  { loginStatus = v; }
}
