package com.app.dao;

import java.util.List;

import org.hibernate.Session;
import org.springframework.stereotype.Repository;

import com.app.App;
import com.app.entity.Employee;
import com.app.entity.ProductivityLog;

@Repository
public class EmployeeDao {

    public void saveEmployee(Employee employee) {
        Session session = App.getSessionFactory().openSession();
        session.beginTransaction();
        session.persist(employee);
        session.getTransaction().commit();
        session.close();
    }

    public List<Employee> getAllEmployees() {
        Session session = App.getSessionFactory().openSession();
        List<Employee> list = session.createQuery("from Employee", Employee.class).list();
        session.close();
        return list;
    }

    public Employee getEmployee(int id) {
        Session session = App.getSessionFactory().openSession();
        Employee employee = session.get(Employee.class, id);
        session.close();
        return employee;
    }

    public void updateEmployee(Employee employee) {
        Session session = App.getSessionFactory().openSession();
        session.beginTransaction();
        session.merge(employee);
        session.getTransaction().commit();
        session.close();
    }

    public void deleteEmployee(int id) {
        Session session = App.getSessionFactory().openSession();
        session.beginTransaction();
        Employee employee = session.get(Employee.class, id);
        if (employee != null) {
            session.remove(employee);
        }
        session.getTransaction().commit();
        session.close();
    }

    public List<Employee> searchEmployees(String keyword) {
        Session session = App.getSessionFactory().openSession();
        List<Employee> list = session
                .createQuery("from Employee where name like :keyword or department like :keyword or role like :keyword", Employee.class)
                .setParameter("keyword", "%" + keyword + "%")
                .list();
        session.close();
        return list;
    }

    public void saveProductivityLog(ProductivityLog log) {
        Session session = App.getSessionFactory().openSession();
        session.beginTransaction();
        session.persist(log);
        session.getTransaction().commit();
        session.close();
    }

    public List<ProductivityLog> getAllProductivityLogs() {
        Session session = App.getSessionFactory().openSession();
        List<ProductivityLog> list = session.createQuery("from ProductivityLog order by workDate desc", ProductivityLog.class).list();
        session.close();
        return list;
    }

    public void deleteProductivityLog(int id) {
        Session session = App.getSessionFactory().openSession();
        session.beginTransaction();
        ProductivityLog log = session.get(ProductivityLog.class, id);
        if (log != null) {
            session.remove(log);
        }
        session.getTransaction().commit();
        session.close();
    }
}
