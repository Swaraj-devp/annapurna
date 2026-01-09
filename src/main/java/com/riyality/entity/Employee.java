package com.riyality.entity;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@AllArgsConstructor
@NoArgsConstructor
@Getter
@Setter
@Table(name="employee")
public class Employee {
	@Id
	   @GeneratedValue(strategy = GenerationType.IDENTITY) 
	@Column(name="id")
    private int id ;
	@Column(name="emp_name")
	private String emp_name;
	@Column(name="date_of_join")
	private String date_of_join;
	@Column(name="mobile_nu")
	private String mobile_nu;
    @Column(name="address")
    private String address;
    @Column(name="designation")
    private String designation;
    @Column(name="password")
    private String password;
	

}
