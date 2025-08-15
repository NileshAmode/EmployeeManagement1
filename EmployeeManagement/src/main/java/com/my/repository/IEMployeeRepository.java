 package com.my.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.my.model.Employee;

public interface IEMployeeRepository extends JpaRepository<Employee, Integer> {
	
	public Employee  findByEmail(String  email);

}
