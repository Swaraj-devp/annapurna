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
@Table(name="login")
public class Login {
	@Id
	@GeneratedValue(strategy= GenerationType.AUTO)
	@Column(name="id")
	private int id;

	@Column(name="username", nullable = false, unique = true)
	private String username;

	@Column(name="password", nullable = false)
	private String password;

	@Column(name="role", nullable = false)
	private String role;

	@Column(name="hotel_id")
	private int hotel_id;
}
