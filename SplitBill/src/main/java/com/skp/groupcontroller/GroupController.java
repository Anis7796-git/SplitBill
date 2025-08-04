package com.skp.groupcontroller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.skp.dto.GroupDto;
import com.skp.dto.GroupResponse;
import com.skp.dto.MemberDTO;
import com.skp.entity.Group;
import com.skp.entity.UserEntity;
import com.skp.service.IServiceMgmt;

import jakarta.servlet.http.HttpSession;



@Controller
@RequestMapping("/groups")
public class GroupController {

	
	@Autowired private IServiceMgmt service;
	
	@GetMapping("/add")
	public String returnAddgroupView() {
	    System.err.print("addgroup view called");
	    return "addGroups";
	}

	
	@PostMapping(value = "/addGroup", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
	public String addGroup(@ModelAttribute GroupDto groupDto,
	        @RequestParam("membersJson") String membersJson,
	        @RequestParam("profileImage") MultipartFile image,
	        HttpSession session,
	        RedirectAttributes redirectAttributes) {
	    
	    UserEntity user = (UserEntity) session.getAttribute("loginUser");
	    
	    try {
	        // Parse JSON members data
	        ObjectMapper objectMapper = new ObjectMapper();
	        List<MemberDTO> members = objectMapper.readValue(membersJson, new TypeReference<List<MemberDTO>>() {});
	        groupDto.setMembers(members);
	        
	        // Handle image upload
	        if (image != null && !image.isEmpty()) {
	            System.out.println("Received file: " + image.getOriginalFilename());
	            groupDto.setProfileImage(image);
	        } else {
	            System.out.println("No file received");
	        }
	        
	        // Set user ID
	        groupDto.setUserId(user.getId());
	        System.out.println("Group data: " + groupDto.toString());
	        
	        // Create group
	        GroupResponse group = service.createGroup(groupDto);
	        
	        return "redirect:/dashboardController/dashboard";
	        
	    } catch (Exception e) {
	        e.printStackTrace();
	        redirectAttributes.addFlashAttribute("error", "Error creating group: " + e.getMessage());
	        return "redirect:/groups/new";
	    }
	}


	/*
	 * @PostMapping("/group/{id}") public ResponseEntity<Group> getGroupDetails(
	 * 
	 * @PathVariable("id") Long groupId, HttpServletRequest request) {
	 * 
	 * System.out.println("✅ FINAL BACKEND RECEIVED:"); System.out.println("ID: " +
	 * groupId); System.out.println("URL: " + request.getRequestURL());
	 * System.out.println("Cookies: " + request.getCookies());
	 * 
	 * Group group = service.FindGroupBYId(groupId); return ResponseEntity.ok()
	 * .header("Access-Control-Allow-Origin", "http://localhost:6788") .body(group);
	 * }
	 */
	
    
	@PostMapping("/group")
    
    public String getGroupDetailsV(@RequestParam("groupId") Long id) {
    
		Group findGroupBYId = service.FindGroupBYId(id);
		System.err.println("=========getGroupDetails========"+findGroupBYId);
		
		return "redirect:/dashboardController/dashboard"; // JSON response
    }
	
}
