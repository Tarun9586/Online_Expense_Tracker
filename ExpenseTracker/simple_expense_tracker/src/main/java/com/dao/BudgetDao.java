package com.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.entity.Budget;
import com.entity.User;

public class BudgetDao {

    private SessionFactory factory;

    public BudgetDao(SessionFactory factory) {
        this.factory = factory;
    }

    public boolean saveBudget(User user, String amount) {
        boolean f = false;
        Transaction tx = null;
        Session session = null;

        try {
            session = factory.openSession();
            tx = session.beginTransaction();

            Budget budget = new Budget(amount, user);
            session.save(budget);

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

    public Budget getBudgetByUser(User user) {
        Budget budget = null;
        Session session = null;

        try {
            session = factory.openSession();
            Query<Budget> q = session.createQuery("from Budget where user.id = :uid", Budget.class);
            q.setParameter("uid", user.getId());

            budget = q.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }

        return budget;
    }
   

}
