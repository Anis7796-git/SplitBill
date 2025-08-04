package com.skp.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.skp.dto.RegisterDto;
import com.skp.entity.UserEntity;
import com.skp.service.IServiceMgmt;
import com.skp.service.JwtService;

import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;




@Controller
public class HomeController {
	
	@Autowired private IServiceMgmt service;
	
	@Autowired
    private JwtService jwtService;
	
	@Autowired AuthenticationManager authManager;
	
	@GetMapping("/home")
	public String showHome() {
		System.err.println("HomeController.showHome()");
		return "home";
	}
	
	@GetMapping("/signup")
	public String registerUser() {
		return "register_user";
	}
	
	
	@GetMapping("/login")
	public String userLogin() {
		
		
		
		return "login";
	}
	
	@PostMapping("/varifyUser")
	public String postMethodName(@RequestParam String email, @RequestParam String password,HttpServletResponse response,HttpSession session) {
		
		UsernamePasswordAuthenticationToken token = new UsernamePasswordAuthenticationToken(email, password);
		
		Authentication authenticate = authManager.authenticate(token);
		
		if(authenticate.isAuthenticated()) {
			
			
			UserDetails userDetails = service.loadUserByUsername(email);
			
			String role = userDetails.getAuthorities().stream().findFirst()
					.map(GrantedAuthority::getAuthority).orElse("USER");
			
			
			
			UserEntity user = getUserByEmail(email);
			System.err.println("HomeController.postMethodName()"+user.toString());
			session.setAttribute("loginUser", user);
            
            String jwtToken = jwtService.generateToken(email, user.getId(), role);
            
            System.err.println("Token  "+jwtToken);
            // 1. Create secure cookie
            Cookie authCookie = new Cookie("auth_token", jwtToken);
            authCookie.setHttpOnly(true);       // Prevent XSS access
            authCookie.setSecure(true);         // Only send over HTTPS
            authCookie.setPath("/");            // Available to all paths
            authCookie.setMaxAge(7 * 24 * 60 * 60); // 7 days expiration
           
            String cookieHeader = String.format(
                    "auth_token=%s; Path=/; HttpOnly; Secure; SameSite=Lax; Max-Age=%d",
                    jwtToken,
                    7 * 24 * 60 * 60
                );
			
            // if need showing user info then collect from user 
			
           response.addCookie(authCookie);
           System.err.println("HomeController.postMethodName()");
           return "redirect:/dashboardController/dashboard";
	    }

	    return "login";
	}
	
	private UserEntity getUserByEmail(String email) {
		UserEntity user=	service.getUserByEmail(email);
		return user;
	}

	@PostMapping("/register")
	public String registerUsers(@ModelAttribute RegisterDto registerDto,Model model) {
		System.out.println("HomeController.registerUsers()");
		String msg = service.registerUsers(registerDto);
		System.err.println(msg);
		model.addAttribute("successRegister", msg);
		
		return "home";
	}
	

}
