package com.java.pizz.dao;

import com.java.pizz.bean.*;
import com.java.pizz.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import java.util.List;

public class OrderDAO {

    /** Place order: validates credit card, deducts balance, clears cart. */
    public String placeOrder(PizzaOrder order) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try {
            // validate credit card
            CreditCard cc = s.get(CreditCard.class, order.getCreditCardNumber());
            if (cc == null) throw new RuntimeException("Credit card not found");
            if (cc.getBalance() < order.getTotalPrice())
                throw new RuntimeException("Insufficient balance");

            // generate order id
            Long c = s.createQuery("SELECT COUNT(o) FROM PizzaOrder o", Long.class).uniqueResult();
            String orderId = "OR" + String.format("%04d", c + 1);
            order.setOrderId(orderId);
            order.setOrderStatus("Pending");

            // deduct balance
            cc.setBalance(cc.getBalance() - order.getTotalPrice());
            s.update(cc);

            // save order
            s.save(order);

            // clear this user's cart
            s.createQuery("DELETE FROM Cart WHERE userId = :uid")
             .setParameter("uid", order.getUserId()).executeUpdate();

            tx.commit();
            return orderId;
        } catch (Exception e) { tx.rollback(); throw e; }
        finally { s.close(); }
    }

    /** Cancel order and refund. */
    public void cancelOrder(String orderId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try {
            PizzaOrder o = s.get(PizzaOrder.class, orderId);
            if (o == null) throw new RuntimeException("Order not found");
            // refund
            CreditCard cc = s.get(CreditCard.class, o.getCreditCardNumber());
            if (cc != null) { cc.setBalance(cc.getBalance() + o.getTotalPrice()); s.update(cc); }
            o.setOrderStatus("Cancelled");
            s.update(o);
            tx.commit();
        } catch (Exception e) { tx.rollback(); throw e; }
        finally { s.close(); }
    }

    public void updateOrderStatus(String orderId, String status) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try {
            PizzaOrder o = s.get(PizzaOrder.class, orderId);
            if (o != null) { o.setOrderStatus(status); s.update(o); }
            tx.commit();
        } catch (Exception e) { tx.rollback(); }
        finally { s.close(); }
    }

    @SuppressWarnings("unchecked")
    public List<PizzaOrder> getOrdersByUser(String userId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        try {
            return s.createQuery("FROM PizzaOrder WHERE userId = :uid ORDER BY orderId DESC")
                    .setParameter("uid", userId).list();
        } finally { s.close(); }
    }

    @SuppressWarnings("unchecked")
    public List<PizzaOrder> getAllOrders() {
        Session s = HibernateUtil.getSessionFactory().openSession();
        try { return s.createQuery("FROM PizzaOrder ORDER BY orderId DESC").list(); }
        finally { s.close(); }
    }

    public void addToCart(Cart cart) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try { s.save(cart); tx.commit(); }
        catch (Exception e) { tx.rollback(); throw e; }
        finally { s.close(); }
    }

    public void removeFromCart(int cartId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        Transaction tx = s.beginTransaction();
        try {
            Cart c = s.get(Cart.class, cartId);
            if (c != null) s.delete(c);
            tx.commit();
        } catch (Exception e) { tx.rollback(); }
        finally { s.close(); }
    }

    @SuppressWarnings("unchecked")
    public List<Cart> getCartByUser(String userId) {
        Session s = HibernateUtil.getSessionFactory().openSession();
        try {
            return s.createQuery("FROM Cart WHERE userId = :uid")
                    .setParameter("uid", userId).list();
        } finally { s.close(); }
    }
}
