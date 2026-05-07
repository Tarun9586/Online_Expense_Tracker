package com.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.entity.User;

public class UserDao {

    private SessionFactory factory;

    public UserDao(SessionFactory factory) {
        this.factory = factory;
    }

    public boolean saveUser(User user) {
        boolean f = false;
        Session session = null;
        Transaction tx = null;

        try {
            session = factory.openSession();
            tx = session.beginTransaction();

            session.save(user);
            tx.commit();
            f = true;

        } catch (Exception e) {
            if (tx != null && tx.isActive()) {
                tx.rollback();
            }
            e.printStackTrace();
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }

        return f;
    }

    public User login(String email, String password) {
        User u = null;
        Session session = null;

        try {
            session = factory.openSession();
            Query q = session.createQuery("from User where email = :em and password = :ps", User.class);
            q.setParameter("em", email);
            q.setParameter("ps", password);

            u = (User) q.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }

        return u;
    }
}
