package com.my.service;

import com.my.model.Admin;

public interface IAdminService {
	
	 public String  saveAdmin(Admin adm);
	 
	 public  Admin  adminLogin(String email);

}
