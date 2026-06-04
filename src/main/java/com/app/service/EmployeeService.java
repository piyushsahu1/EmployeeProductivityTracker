package com.app.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.app.dao.EmployeeDao;
import com.app.entity.Employee;
import com.app.entity.ProductivityLog;

@Service
public class EmployeeService {

    @Autowired
    private EmployeeDao dao;

    public void addEmployee(Employee employee) {
        dao.saveEmployee(employee);
    }

    public List<Employee> getAllEmployees() {
        return dao.getAllEmployees();
    }

    public Employee getEmployeeById(int id) {
        return dao.getEmployee(id);
    }

    public void updateEmployee(Employee employee) {
        dao.updateEmployee(employee);
    }

    public void deleteEmployee(int id) {
        dao.deleteEmployee(id);
    }

    public List<Employee> searchEmployees(String keyword) {
        return dao.searchEmployees(keyword);
    }

    public void addProductivityLog(ProductivityLog log) {
        dao.saveProductivityLog(log);
    }

    public List<ProductivityLog> getAllProductivityLogs() {
        return dao.getAllProductivityLogs();
    }

    public void deleteProductivityLog(int id) {
        dao.deleteProductivityLog(id);
    }
}
