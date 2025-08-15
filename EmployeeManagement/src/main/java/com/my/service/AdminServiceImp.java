package com.my.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.my.model.Admin;
import com.my.repository.IAdminRepository;

@Service
public class AdminServiceImp implements IAdminService {

	 
	@Autowired
	private IAdminRepository admRepo;
	
	 
	@Override
	public String saveAdmin(Admin adm) {
		 try
		 {
			  Admin byEmail = admRepo.findByEmail(adm.getEmail());
			  if(byEmail == null)
			  {
				  admRepo.save(adm);
				  return "Register Successfully";
			  }
			  else
			  {
				  return "Already  Registered ";
			  }
		 }
		 catch (Exception e) {
			 return "Not  register";
		}
		
	}


	@Override
	public  Admin adminLogin(String email) {
		
		   Admin byEmail = admRepo.findByEmail(email);
		  
		return byEmail;
	}

}
