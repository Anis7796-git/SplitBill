package com.skp.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.skp.entity.Payment;

public interface PaymentRepository  extends JpaRepository<Payment, Long>{

}
