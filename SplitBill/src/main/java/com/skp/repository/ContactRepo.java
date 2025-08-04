package com.skp.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.skp.entity.Contact;

public interface ContactRepo extends JpaRepository<Contact, Long> {

	
	
}
