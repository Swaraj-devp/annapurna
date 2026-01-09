package com.riyality.cntrl;

import java.util.List;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.SessionAttributes;

import com.riyality.entity.Login;
import com.riyality.service.UserService;

@Controller
@SessionAttributes("loggedUser")
@RequestMapping("/login")
public class LoginController {

    @Autowired
    private UserService userService;

    @PostMapping
    public String login(@RequestParam String username, @RequestParam String password, Model model, HttpSession session) {
        try {
            // Check if the username and password are valid
            Login loggedUser = userService.getUsernameAndPassword(username, password);

            if (loggedUser == null) {  
                model.addAttribute("errorMessage", "Invalid username or password");
                return "login/login";  
            }

            // Store the user in session
            session.setAttribute("loggedUser", loggedUser);
            session.setAttribute("role", loggedUser.getRole());
            // Add dashboard fields to the model based on role
         //  List<String> dashboardFields = userService.getDashboardFields(loggedUser.getRole());
         //   model.addAttribute("fields", dashboardFields);

            return "mainDashboard/index";  

        } catch (Exception e) {  
            model.addAttribute("errorMessage", "An unexpected error occurred");
            return "login/login"; 
        }
    }

    @GetMapping
    public String viewDashboard(Model model, HttpSession session) {
        Login loggedUser = (Login) session.getAttribute("loggedUser");

        if (loggedUser == null) {
            return "redirect:/login/login"; 
        }

        List<String> dashboardFields = userService.getDashboardFields(loggedUser.getRole());
        model.addAttribute("fields", dashboardFields );
        return "mainDashboard/index"; 
    }
}
