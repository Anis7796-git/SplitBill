package com.skp.dto;

import java.util.List;

import org.springframework.web.multipart.MultipartFile;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class GroupDto {

	  private String groupName;
	    private List<MemberDTO> members;
	    private GroupType type;  // Using enum for type safety
	    private boolean simplifyDebts;
	    private MultipartFile profileImage; // Better for file uploads in Spring
	    // private byte[] profileImage; // Alternative if storing as byte array
	    
	    private Long userId;

}
