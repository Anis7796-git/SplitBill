package com.skp.service;

import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import com.skp.dto.GroupDto;
import com.skp.dto.GroupResponse;
import com.skp.dto.MemberDTO;
import com.skp.dto.RegisterDto;
import com.skp.entity.Contact;
import com.skp.entity.Group;
import com.skp.entity.GroupMember;
import com.skp.entity.UserEntity;
import com.skp.exception.GroupNotFoundException;
import com.skp.exception.ImageNullPointerException;
import com.skp.repository.ContactRepo;
import com.skp.repository.IUserRepo;
import com.skp.repostory.GroupRepository;

import jakarta.transaction.Transactional;
@Service
public class ServiceMgmt implements IServiceMgmt{

	@Autowired private BCryptPasswordEncoder pwdEncoder;
	
	@Autowired private IUserRepo repo;
	
	@Autowired private ContactRepo contactrepo;
	
	@Autowired private GroupRepository grouprepo;
	
	@Override
	public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {
	
		
		
		
		UserEntity userEntity=repo.findByEmail(email);
		if(userEntity!=null) {
			return new User(userEntity.getEmail(),userEntity.getPassword(),Collections.singletonList(new SimpleGrantedAuthority("user")));
		}else {
		
		throw new UsernameNotFoundException("User not found with email: " + email);}
	}

	@Override
	public String registerUsers(RegisterDto dto) {
		
		UserEntity userentity= new UserEntity();
		
		String encode = pwdEncoder.encode(dto.getPassword());
		
		
		dto.setPassword(encode);
		
		
		BeanUtils.copyProperties(dto, userentity);
		
		  Long id = repo.save(userentity).getId();
		
		return "User register Successfully with id Number"+id;
	}

	@Override
	public UserEntity getUserByEmail(String email) {
		
		
		System.err.println("ServiceMgmt.getUserByEmail()"+email);
		return  repo.findByEmail(email);
	}

	@Override
	public String saveContact(Contact contact) {
	
			Long id = contactrepo.save(contact).getId();
		
		
		
		
		
		return "contact successfully Added with Id"+id;
	}



	
	@Override
	 @Transactional
	    public GroupResponse createGroup(GroupDto groupDTO) {
	        // Create and save group
	        Group group = new Group();
	        group.setName(groupDTO.getGroupName());
	      //  group.setType(groupDTO.getType());
	        group.setType(groupDTO.getType());
	        group.setSimplifyDebts(groupDTO.isSimplifyDebts());
	       group.setUserId(groupDTO.getUserId());
	        Set<MemberDTO> members = new HashSet<>();

	        if (groupDTO.getMembers() != null) {
	            members.addAll(groupDTO.getMembers());
	        }

	        Set<GroupMember> groupMembers = new HashSet<>();

	        for (MemberDTO memberDTO : members) {
	            GroupMember groupMember = new GroupMember();
	            BeanUtils.copyProperties(memberDTO, groupMember); // Copy properties field-by-field
	            groupMembers.add(groupMember);
	            groupMember.setGroup(group); 	
	        }

	        group.setMembers(groupMembers);

	        
	        
	        try {
				group.setImage(groupDTO.getProfileImage().getBytes());
			} catch (java.io.IOException e) {
				throw new ImageNullPointerException("Pleaase added image somthing went wrong");
					}
	        
//	        try {
//				group.setImage(groupImage.getBytes());
//			} catch (java.io.IOException e) {
//				
//			}
//	        
	        
	         
	        Group savedGroup = grouprepo.save(group);
	        if (savedGroup != null && savedGroup.getId() != null) {
	        	System.err.println("successfully save ");
	        return new GroupResponse(savedGroup.getId(),savedGroup.getName(),"Successfull group added ");
	        }else {
	        System.err.println("failed to add");
	        return new GroupResponse(null,null,"failed to add group");
	        
	        }
	}

	@Override
	public List<Group> FindGroupBYUserId(Long id) {
	    return Optional.ofNullable(grouprepo.findGroupsWithMembersAndPaymentsByUserId(id))
	                   .orElse(Collections.emptyList());
	}

	@Override
	public Group FindGroupBYId(Long id) {
	    return grouprepo.findGroupWithMembersByGroupId(id)
	                    .orElseThrow(() -> new GroupNotFoundException("Group not found with id: " + id));
	}

	
}
