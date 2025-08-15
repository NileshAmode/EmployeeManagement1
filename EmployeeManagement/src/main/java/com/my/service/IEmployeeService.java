package com.my.service;

import java.util.List;

import com.my.model.Employee;

public interface IEmployeeService {
	
	  public String  saveEmployee(Employee emp);
	  
	  public List<Employee> getAllEmployee();
	  
	  Employee getEmployeeById(Integer id);
	   
	  public boolean updateEmployee(Employee employee);
	  
	  public boolean deleteEmployee(Integer id);

}
