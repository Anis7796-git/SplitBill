package com.skp.service;

import java.util.List;

import org.springframework.security.core.userdetails.UserDetailsService;

import com.skp.dto.GroupDto;
import com.skp.dto.GroupResponse;
import com.skp.dto.RegisterDto;
import com.skp.entity.Contact;
import com.skp.entity.Group;
import com.skp.entity.UserEntity;

public interface IServiceMgmt extends UserDetailsService {
	
	public String registerUsers(RegisterDto dto);

	public UserEntity getUserByEmail(String email);

	public String saveContact(Contact contact);

	

	public GroupResponse createGroup(GroupDto groupDto);

	public List<Group> FindGroupBYUserId(Long id);

	public Group FindGroupBYId(Long id);

}
