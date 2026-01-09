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
@Table(name="hotel")
public class Hotel {
	@Id
	@GeneratedValue(strategy= GenerationType.AUTO)
	@Column(name="id")
private int id;
	@Column(name="hotel_name")
	private String hotel_name;
	
	@Column(name="hotel_owner")
	private String hotel_owner;
	@Column(name="contact_no")
	private String contact_no;
	@Column(name="address")
	private String address;
	@Column(name="status")
	private String status;
}
