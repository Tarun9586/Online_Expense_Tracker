package com.dao;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import java.util.ArrayList;
import java.util.List;
import org.hibernate.query.Query;
import com.entity.Expense;
import com.entity.User;

public class ExpenseDao {

    private SessionFactory factory;

    public ExpenseDao(SessionFactory factory) {
        this.factory = factory;
    }

    public boolean saveExpense(Expense ex) {
        boolean f = false;
        Transaction tx = null;
        try (Session session = factory.openSession()) {
            tx = session.beginTransaction();
            session.save(ex);
            tx.commit();
            f = true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
        return f;
    }

    public List<Expense> getALLExpenseByUser(User user) {
        List<Expense> list = new ArrayList<>();
        try (Session session = factory.openSession()) {
            Query<Expense> q = session.createQuery("from Expense where user = :us", Expense.class);
            q.setParameter("us", user);
            list = q.list();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    public Expense getExpenseById(int id) {
        Expense ex = null;
        try (Session session = factory.openSession()) {
            ex = session.get(Expense.class, id); // use session.get for ID fetch
        } catch (Exception e) {
            e.printStackTrace();
        }
        return ex;
    }

    public boolean updateExpense(Expense ex) {
        boolean f = false;
        Transaction tx = null;
        try (Session session = factory.openSession()) {
            tx = session.beginTransaction();
            session.saveOrUpdate(ex);
            tx.commit();
            f = true;
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
        return f;
    }

    public boolean deleteExpense(int id) {
        boolean f = false;
        Transaction tx = null;
        try (Session session = factory.openSession()) {
            tx = session.beginTransaction();
            Expense ex = session.get(Expense.class, id);
            if (ex != null) {
                session.delete(ex);
                tx.commit();
                f = true;
            }
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
        return f;
    }
}
