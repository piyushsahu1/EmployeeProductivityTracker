package com.app.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.ModelAndView;

import com.app.entity.Employee;
import com.app.entity.ProductivityLog;
import com.app.service.EmployeeService;

@Controller
public class HomeController {

    @Autowired
    private EmployeeService service;

    @GetMapping("/")
    public ModelAndView home() {
        List<Employee> employees = service.getAllEmployees();
        List<ProductivityLog> logs = service.getAllProductivityLogs();
        ModelAndView mv = new ModelAndView();
        mv.setViewName("index");
        mv.addObject("employees", employees);
        mv.addObject("logs", logs);
        return mv;
    }
}
