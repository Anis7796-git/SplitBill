package com.skp.repostory;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import com.skp.entity.Group;

public interface GroupRepository extends JpaRepository<Group, Long> {
	
	/*
	 * @Query("SELECT g FROM Group g LEFT JOIN FETCH g.members WHERE g.userId = :userId"
	 * ) List<Group> findGroupsWithMembersByUserId(@Param("userId") Long userId);
	 */
	 
	@Query("SELECT DISTINCT g FROM Group g " +
		       "LEFT JOIN FETCH g.members " +
		       "LEFT JOIN FETCH g.payments " +
		       "WHERE g.userId = :userId")
		List<Group> findGroupsWithMembersAndPaymentsByUserId(@Param("userId") Long userId);

	
	
	 @Query("SELECT g FROM Group g LEFT JOIN FETCH g.members WHERE g.id = :groupId")
	 Optional<Group> findGroupWithMembersByGroupId(@Param("groupId") Long groupId);
}