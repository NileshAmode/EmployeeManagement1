package com.my.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.my.model.Admin;

public interface IAdminRepository  extends JpaRepository<Admin, Integer>{
	
	
	public Admin findByEmail(String  email);

}
