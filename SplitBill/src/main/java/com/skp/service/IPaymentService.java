package com.skp.service;

import org.springframework.web.multipart.MultipartFile;

import com.skp.entity.Payment;

public interface IPaymentService {

	

		Payment addExpense(Long groupId, Long paidByMemberId, Double amount, String description, MultipartFile bill,
			String notes);

}
