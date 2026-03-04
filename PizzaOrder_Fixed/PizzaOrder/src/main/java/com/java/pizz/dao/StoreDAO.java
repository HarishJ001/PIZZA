package com.java.pizz.dao;

import com.java.pizz.bean.PizzaStore;
import com.java.pizz.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.List;

public class StoreDAO {

    public void addStore(PizzaStore st) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try {
            Long c = s.createQuery("SELECT COUNT(p) FROM PizzaStore p", Long.class).uniqueResult();
            st.setStoreId("ST" + String.format("%04d", c + 1));
            s.save(st); tx.commit();
        } catch (Exception e) { tx.rollback(); throw e; }
        finally { s.close(); }
    }

    public void updateStore(PizzaStore st) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try { s.update(st); tx.commit(); }
        catch (Exception e) { tx.rollback(); }
        finally { s.close(); }
    }

    public void deleteStore(String storeId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try {
            PizzaStore st = s.get(PizzaStore.class, storeId);
            if (st != null) s.delete(st);
            tx.commit();
        } catch (Exception e) { tx.rollback(); }
        finally { s.close(); }
    }

    public PizzaStore getStoreById(String storeId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        try { return s.get(PizzaStore.class, storeId); }
        finally { s.close(); }
    }

    @SuppressWarnings("unchecked")
    public List<PizzaStore> getAllStores() {
        Session s = HibernateUtil.getSessionFactory().openSession();
        try { return s.createQuery("FROM PizzaStore").list(); }
        finally { s.close(); }
    }
}
