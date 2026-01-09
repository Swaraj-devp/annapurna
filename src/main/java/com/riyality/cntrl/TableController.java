package com.riyality.cntrl;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class TableController {
	

	@GetMapping( "/table" )
	public String table(){
		return "table/addTable";
	}

	@GetMapping( "/tableList" )
	public String tableList(Model model){
		int numberOfTables=10;
		model.addAttribute("numberOfTable", numberOfTables);
		System.out.println("controller");
		return "table/TableList";
	}
	@GetMapping( "/order" )
	public String showOrder(){
		return "table/order";
	}

	
}
