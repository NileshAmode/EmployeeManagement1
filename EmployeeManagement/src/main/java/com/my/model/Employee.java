package com.my.model;

import jakarta.persistence.*;
import lombok.Data;

import java.time.LocalDate;

@Entity
@Table(name = "employees")
@Data
public class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY) // Auto-incremented ID
    private Integer id;

    @Column(name = "first_name",length = 20)
    private String firstName;

    @Column(name = "last_name",length = 20)
    private String lastName;

    @Column(length = 30)
    private String email;

    @Column()
    private String gender;

    @Column()
    private Double salary;

    @Column()
    private String designation;

    @Column(name = "joining_date", length = 20)
    private LocalDate joiningDate;

    @Column(length = 100)
    private String address;

    
}

