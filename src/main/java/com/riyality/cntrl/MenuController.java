package com.riyality.cntrl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;

import com.riyality.entity.Employee;
import com.riyality.entity.Hotel;
import com.riyality.entity.Menus;
import com.riyality.service.HotelService;
import com.riyality.service.MenuService;

@Controller
@RequestMapping("/menus")
public class MenuController {

    @Autowired
    private HotelService hotelService;

    @Autowired
    private MenuService menuService;

    @GetMapping("/add")
    public String addMenus(Model model) {
        /*List<Hotel> hotels = hotelService.getActiveHotels();*/
       /* model.addAttribute("hotels", hotels);*/
        return "menus/add"; 
    }

    @PostMapping(value = "/add", consumes = "application/json")
    public String addMenu(@RequestBody List<Menus> menus) {
        if (menus == null) {
            System.out.println("Menus is null");
        } else {
            System.out.println("Received menus: " + menus);
        }
        for (Menus menu : menus) {
            menuService.addMenu(menu);
        }
        return "redirect:/menus/add";
    }
    
    @RequestMapping("/all")
	public String allMenu(Model model){
		List<Menus> list= menuService.allMenus();
		System.out.println("Fetched Menus: " + list);  
		model.addAttribute("menus", list);
		return "menus/all";
	}

}
