package com.java.pizz.dao;

import com.java.pizz.bean.FoodItem;
import com.java.pizz.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.List;

public class FoodDAO {

    public void addFood(FoodItem f) {
        String id = generateFoodId();
        f.setFoodId(id);
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try { s.save(f); tx.commit(); }
        catch (Exception e) { tx.rollback(); throw e; }
        finally { s.close(); }
    }

    public void updateFood(FoodItem f) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try { s.update(f); tx.commit(); }
        catch (Exception e) { tx.rollback(); throw e; }
        finally { s.close(); }
    }

    public void deleteFood(String foodId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try {
            FoodItem f = s.get(FoodItem.class, foodId);
            if (f != null) s.delete(f);
            tx.commit();
        } catch (Exception e) { tx.rollback(); }
        finally { s.close(); }
    }

    public FoodItem getFoodById(String foodId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        try { return s.get(FoodItem.class, foodId); }
        finally { s.close(); }
    }

    @SuppressWarnings("unchecked")
    public List<FoodItem> getAllFood() {
        Session s = HibernateUtil.getSessionFactory().openSession();
        try { return s.createQuery("FROM FoodItem").list(); }
        finally { s.close(); }
    }

    private String generateFoodId() {
        Session s = HibernateUtil.getSessionFactory().openSession();
        try {
            Long c = s.createQuery("SELECT COUNT(f) FROM FoodItem f", Long.class).uniqueResult();
            return "FD" + String.format("%04d", c + 1);
        } finally { s.close(); }
    }
}
