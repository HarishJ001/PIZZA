package com.java.pizz.dao;

import com.java.pizz.bean.UserCredentials;
import com.java.pizz.bean.UserProfile;
import com.java.pizz.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

public class UserDAO {

    /** Register a new customer. Returns generated userId like "JO1001". */
    public String registerUser(UserProfile profile, String password) {
        String userId = generateUserId(profile.getFirstName(), profile.getLastName());
        profile.setUserId(userId);

        UserCredentials cred = new UserCredentials();
        cred.setUserId(userId);
        cred.setPassword(password);
        cred.setUserType("C");
        cred.setLoginStatus(0);

        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try {
            s.save(profile);
            s.save(cred);
            tx.commit();
        } catch (Exception e) {
            tx.rollback();
            throw e;
        } finally { s.close(); }
        return userId;
    }

    /** Returns "A", "C", "INVALID"(wrong password), or "FAIL"(not found). */
    public String login(String userId, String password) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        try {
            UserCredentials c = s.get(UserCredentials.class, userId);
            if (c == null) return "FAIL";
            if (!c.getPassword().equals(password)) return "INVALID";
            // mark logged-in
            Transaction tx = s.beginTransaction();
            c.setLoginStatus(1);
            s.update(c);
            tx.commit();
            return c.getUserType();
        } finally { s.close(); }
    }

    public void logout(String userId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try {
            UserCredentials c = s.get(UserCredentials.class, userId);
            if (c != null) { c.setLoginStatus(0); s.update(c); }
            tx.commit();
        } catch (Exception e) { tx.rollback(); }
        finally { s.close(); }
    }

    public boolean changePassword(String userId, String oldPwd, String newPwd) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try {
            UserCredentials c = s.get(UserCredentials.class, userId);
            if (c == null || !c.getPassword().equals(oldPwd)) { tx.rollback(); return false; }
            c.setPassword(newPwd);
            s.update(c);
            tx.commit();
            return true;
        } catch (Exception e) { tx.rollback(); return false; }
        finally { s.close(); }
    }

    public UserProfile getUserProfile(String userId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        try { return s.get(UserProfile.class, userId); }
        finally { s.close(); }
    }

    // userId = first2UpperCase(firstName) + first2UpperCase(lastName) + 4-digit sequence
    private String generateUserId(String first, String last) {
        String base = (first.substring(0, Math.min(2, first.length()))
                     + last.substring(0, Math.min(2, last.length()))).toUpperCase();
        Session s = HibernateUtil.getSessionFactory().openSession();
        try {
            Long count = s.createQuery("SELECT COUNT(u) FROM UserProfile u", Long.class)
                          .uniqueResult();
            return base + String.format("%04d", count + 1);
        } finally { s.close(); }
    }
}
