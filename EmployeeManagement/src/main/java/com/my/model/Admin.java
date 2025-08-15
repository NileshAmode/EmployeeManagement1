package com.my.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.Data;

@Entity
@Data
@Table(name = "Admins")

public class Admin {
	
	 @Id
	@GeneratedValue(strategy = GenerationType.IDENTITY) // Auto-incremented ID
    private Integer id;
	 
	 @Column(length = 20)
    private String fname;
	 
	 @Column(length = 20)
    private String lname;
	 
	 @Column(length = 20)
    private String email;
	 
	 @Column(length = 20)
    private String password;
	 
	 @Column(length = 12)
    private String aadhar;
	 
	 @Column(length = 100)
    private String address;
	 
    private String gender;

}
