package com.app;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

import com.app.entity.Employee;
import com.app.entity.ProductivityLog;

public class App {

    private static SessionFactory factory;

    static {
        factory = new Configuration()
                .configure("hibernate.cfg.xml")
                .addAnnotatedClass(Employee.class)
                .addAnnotatedClass(ProductivityLog.class)
                .buildSessionFactory();
    }

    public static SessionFactory getSessionFactory() {
        return factory;
    }
}
