package com.app.controller;

import java.sql.Date;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.app.entity.Employee;
import com.app.entity.ProductivityLog;
import com.app.service.EmployeeService;

@Controller
public class EmployeeController {

    @Autowired
    private EmployeeService service;

    @GetMapping("/addEmployee")
    public String addEmployeePage() {
        return "addEmployee";
    }

    @PostMapping("/saveEmployee")
    public String saveEmployee(
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("department") String department,
            @RequestParam("role") String role,
            @RequestParam("status") String status) {
        Employee employee = new Employee();
        employee.setName(name);
        employee.setEmail(email);
        employee.setDepartment(department);
        employee.setRole(role);
        employee.setStatus(status);
        service.addEmployee(employee);
        return "redirect:/viewEmployee";
    }

    @GetMapping("/viewEmployee")
    public ModelAndView viewEmployee() {
        List<Employee> list = service.getAllEmployees();
        ModelAndView mv = new ModelAndView();
        mv.setViewName("viewEmployee");
        mv.addObject("employees", list);
        return mv;
    }

    @GetMapping("/editEmployee")
    public ModelAndView editEmployee(@RequestParam("id") int id) {
        Employee employee = service.getEmployeeById(id);
        ModelAndView mv = new ModelAndView();
        mv.setViewName("editEmployee");
        mv.addObject("employee", employee);
        return mv;
    }

    @PostMapping("/updateEmployee")
    public String updateEmployee(
            @RequestParam("id") int id,
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("department") String department,
            @RequestParam("role") String role,
            @RequestParam("status") String status) {
        Employee employee = new Employee();
        employee.setId(id);
        employee.setName(name);
        employee.setEmail(email);
        employee.setDepartment(department);
        employee.setRole(role);
        employee.setStatus(status);
        service.updateEmployee(employee);
        return "redirect:/viewEmployee";
    }

    @GetMapping("/deleteEmployee")
    public String deleteEmployee(@RequestParam("id") int id) {
        service.deleteEmployee(id);
        return "redirect:/viewEmployee";
    }

    @GetMapping("/searchEmployee")
    public String searchEmployeePage() {
        return "searchEmployee";
    }

    @PostMapping("/searchEmployee")
    public ModelAndView searchEmployee(@RequestParam("keyword") String keyword) {
        List<Employee> list = service.searchEmployees(keyword);
        ModelAndView mv = new ModelAndView();
        mv.setViewName("viewEmployee");
        mv.addObject("employees", list);
        return mv;
    }

    @GetMapping("/addProductivity")
    public ModelAndView addProductivityPage() {
        ModelAndView mv = new ModelAndView();
        mv.setViewName("addProductivity");
        mv.addObject("employees", service.getAllEmployees());
        return mv;
    }

    @PostMapping("/saveProductivity")
    public String saveProductivity(
            @RequestParam("employeeId") int employeeId,
            @RequestParam("taskTitle") String taskTitle,
            @RequestParam("taskStatus") String taskStatus,
            @RequestParam("hoursWorked") int hoursWorked,
            @RequestParam("productivityScore") int productivityScore,
            @RequestParam("workDate") String workDate) {
        ProductivityLog log = new ProductivityLog();
        log.setEmployeeId(employeeId);
        log.setTaskTitle(taskTitle);
        log.setTaskStatus(taskStatus);
        log.setHoursWorked(hoursWorked);
        log.setProductivityScore(productivityScore);
        log.setWorkDate(Date.valueOf(workDate));
        service.addProductivityLog(log);
        return "redirect:/viewProductivity";
    }

    @GetMapping("/viewProductivity")
    public ModelAndView viewProductivity() {
        ModelAndView mv = new ModelAndView();
        mv.setViewName("viewProductivity");
        mv.addObject("logs", service.getAllProductivityLogs());
        mv.addObject("employees", service.getAllEmployees());
        return mv;
    }

    @GetMapping("/deleteProductivity")
    public String deleteProductivity(@RequestParam("id") int id) {
        service.deleteProductivityLog(id);
        return "redirect:/viewProductivity";
    }
}
