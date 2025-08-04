package com.skp.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.skp.entity.Settlement;

public interface SettlementRepository extends JpaRepository<Settlement, Long> {

}
