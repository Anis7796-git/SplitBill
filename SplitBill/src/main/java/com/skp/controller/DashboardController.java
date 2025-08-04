package com.skp.controller;

import java.util.List;
import java.util.Set;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.skp.entity.Contact;
import com.skp.entity.Group;
import com.skp.entity.Payment;
import com.skp.entity.UserEntity;
import com.skp.service.IServiceMgmt;

import io.jsonwebtoken.io.IOException;
import jakarta.servlet.http.HttpSession;




@Controller
@RequestMapping("/dashboardController")
public class DashboardController {
	
	@Autowired IServiceMgmt service;
	
	
	
	
	
	@GetMapping("/dashboard")
	public String dashboard(HttpSession session,Model model) {
		System.err.println("DashboardController.dashboard()");
		UserEntity user  =(UserEntity) session.getAttribute("loginUser");
		
	    if (user == null) {
	        return "redirect:/login"; 
	    }

		
		List<Group> findGroupBYUserId = service.FindGroupBYUserId(user.getId());
		
		
		
		for (Group group : findGroupBYUserId) {
			
			System.out.println(group.getId());
			System.out.println(group.getMembers());
			Set<Payment> payments = group.getPayments();
			
			for (Payment payment : payments) {
				payment.getId();
			}
			
			System.out.println(group.getPayments());
		}
		System.out.println();
		model.addAttribute("UserGroup", findGroupBYUserId);
		
		
		return "dashboard";
	}
	
	
	
	
	
	
	
	
	
	@GetMapping("/friends")
	public String friendsPage() {
		
		
		
		return "friends";
	}
	
	
	@PostMapping("/addcontact")
    public String addContact(@ModelAttribute Contact contact, 
                           @RequestParam("image") MultipartFile file,
                           Model model) throws IOException, java.io.IOException {
        
        if (!file.isEmpty()) {
            contact.setImage(file.getBytes());
        }
        
        
        
        String msg = service.saveContact(contact);
        
        model.addAttribute("msg", msg != null ? msg : "Failed to add contact");
        return "friends";
    }
	
	
	
	

}
