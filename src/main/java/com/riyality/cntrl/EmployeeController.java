package com.riyality.cntrl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.riyality.entity.Employee;
import com.riyality.service.EmployeeService;

@Controller
@RequestMapping("/employee")
public class EmployeeController {

	@Autowired
	private EmployeeService empService;
	
	@GetMapping
	public String addEmployee(){
		return "/employee/addEmployee";
	}
	
	@PostMapping("/addEmp")
	public String AddEmployee(Employee e,Model model){
	boolean isAdded=	empService.EmployeeAdd(e);
		
	if(isAdded){
		model.addAttribute("msg","Add Emplyee Succfull");
		return "employee/result";
	}else{
		model.addAttribute("msg", "Faild to Add");
		return "employee/result";
	}
		
	}
	@RequestMapping("/all")
	public String allData(Model model){
		List<Employee> list= empService.allEmployee();
		model.addAttribute("emp", list);
		return "employee/all";
	}
	@RequestMapping("/select-employee")
	public String getEmployeeId(@RequestParam int id,Model model){
		Employee e= empService.findById(id);
		if(e !=null){
			model.addAttribute("customer", e);
			return "employee/update";
			
		}else{
			model.addAttribute("msg", "Employee Not Found");
			return "employee/update";
		}
	}
	@RequestMapping(value = "/update", method = RequestMethod.POST)
	public String updateEmployee(@ModelAttribute Employee e,Model model){
		boolean isadded= empService.employeeUpdate(e);
		if(isadded){
			model.addAttribute("msg", "Employee Udate Sccsfull");
			return "employee/result";
		}
		else{
			model.addAttribute("msg", "Falid Update");
			
		}
		return "redirect:/all";
	}
	
	@RequestMapping("/delete-employee")
	public String deletEmployee(@RequestParam int id, Model model){
		boolean isAdded= empService.deletEmployee(id);
		if(isAdded){
			model.addAttribute("msg", "Delete Sccsfull");
			return "employee/result";
		}else{
			model.addAttribute("msg", "Faild Delete");
			
		}
		return "redirect:/all";
	}
		
	
}



