package com.riyality.cntrl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.riyality.entity.Hotel;
import com.riyality.service.HotelService;


@RequestMapping("/hotels")
@Controller
public class HotelController {
	 @Autowired
	    private HotelService hotelService;

	    @GetMapping("/addform")
	    public String addForm() {
	        return "hotel/add";
	    }

	    @PostMapping("/add")
	    public String addHotel(@ModelAttribute Hotel hotel, Model model) {
	       
	        boolean isAdded = hotelService.addHotel(hotel);
	        
	        if (isAdded) {
	            model.addAttribute("sucessMsg", "Added successfully");
	            return "success";
	        } else {
	            model.addAttribute("errorMsg", "Failed to add");
	           
	        }
	        return "redirect:/hotels/show";
	    }
	    
	   
	
	
	@GetMapping("/updateform/{id}")
	public String getHotelId(@PathVariable int id, Model model) {
	    Hotel hotel = hotelService.findById(id);
	    if (hotel != null) {
	        model.addAttribute("hotel", hotel);
	        return "hotel/update";  
	    } else {
	        model.addAttribute("msg", "hotel Not Found");
	        return "hotel/update";  
	    }
	}

	@PostMapping(value = "/update")
	public String updateHotel(@ModelAttribute Hotel hotel,Model model){
		boolean isUpdated= hotelService.updateHotel(hotel);
		if(isUpdated){
			model.addAttribute("msg", "hotel Added Sucessfully");
			return "success";
		}
		else{
			model.addAttribute("msg", "unable to Update");
			
		}
		return "redirect:/hotels/show";
	}
	
	
	@GetMapping("/details/{id}")
	public String getHotelIdRecord(@PathVariable int id, Model model) {
	    Hotel hotel = hotelService.findById(id);
	    if (hotel != null) {
	        model.addAttribute("hotel", hotel);
	        return "hotel/detailsById";  
	    } else {
	        model.addAttribute("msg", "hotel Not Found");
	        
	    }
	    return "redirect:/hotels/show";
	}
	
	@GetMapping("/deactivateHotel/{id}")
    public String deactivateHotel(@PathVariable int id, RedirectAttributes redirectAttributes) {
        boolean isDeactivated = hotelService.deactivateHotel(id);

        if (isDeactivated) {
            redirectAttributes.addFlashAttribute("successMessage", "Hotel deactivated successfully.");
        } else {
            redirectAttributes.addFlashAttribute("errorMessage", "Hotel deactivation failed.");
        }

        return "redirect:/hotels/show"; 
    }



@GetMapping("/show")
public String listActiveHotels(Model model) {
    List<Hotel> activeHotels = hotelService.getActiveHotels();
    model.addAttribute("hotels", activeHotels);
    return "hotel/list"; 
}
}

