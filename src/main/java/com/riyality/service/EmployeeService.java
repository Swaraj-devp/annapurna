package com.riyality.service;


import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.riyality.entity.Employee;
import com.riyality.repository.EmployeeRepository;

@Service
public class EmployeeService {
@Autowired
private  EmployeeRepository emprepo;

public boolean EmployeeAdd(Employee e) {
   try {
	   emprepo.save(e);
	   return true;
} catch (Exception e1) {
	e1.printStackTrace();
	return false;
}
	
	
}

public List<Employee> allEmployee() {
	
	return emprepo.findAll();
}

public Employee findById(int id) {
	
	Optional<Employee> e1= emprepo.findById(id); 
	return  e1.orElse(null);
}

public boolean employeeUpdate(Employee e) {
	if(e!=null){
		emprepo.save(e);
		return true;
	}else{
	return false;
}	
	
}

public boolean deletEmployee(int id) {
	
	try {
		emprepo.deleteById(id);
		return true;

	} catch (Exception e) {
		e.printStackTrace();

		return false;
	}

}
	
}
