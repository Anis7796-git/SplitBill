package com.skp.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.skp.entity.UserEntity;

public interface IUserRepo extends JpaRepository<UserEntity, Long>{

	UserEntity findByEmail(String email);

}
