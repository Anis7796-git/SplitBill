package com.skp.repostory;

import org.springframework.data.jpa.repository.JpaRepository;

import com.skp.entity.GroupMember;

public interface GroupMemberRepository extends JpaRepository<GroupMember, Long> {
   
}