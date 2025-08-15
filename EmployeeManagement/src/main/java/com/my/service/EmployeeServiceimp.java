package com.my.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;

import com.my.model.Employee;
import com.my.repository.IEMployeeRepository;

@Service
public class EmployeeServiceimp implements IEmployeeService {

	@Autowired
	private IEMployeeRepository empRepo;
	
	@Override
	public String saveEmployee(Employee emp) {
		 
		if(empRepo.findByEmail(emp.getEmail())== null)
		{
			empRepo.save(emp);
			return "Employee  save  With iD " + emp.getId();
		}
		else
		{
			return "Email  Exist";
		}
		
	}

	@Override
	public List<Employee> getAllEmployee() {
		
		return empRepo.findAll(Sort.by(Sort.Direction.ASC, "id"));
	}

	 public Employee getEmployeeById(Integer id) {
	        return empRepo.findById(id).orElse(null);
	    }
	 
	  public boolean updateEmployee(Employee employee) { 
		  if (empRepo.existsById(employee.getId())) {
	            empRepo.save(employee);
	            return true;
	        }
	        return false;
	    }

	@Override
	public boolean deleteEmployee(Integer id) {
		try
		{
			empRepo.deleteById(id);
			return true;
		}
		catch (Exception e) {
			return  false;
		}
		
	}
	  

}
