package com.skp.service;

import java.io.IOException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import com.skp.entity.Group;
import com.skp.entity.GroupMember;
import com.skp.entity.Payment;
import com.skp.repository.PaymentRepository;
import com.skp.repostory.GroupMemberRepository;
import com.skp.repostory.GroupRepository;

@Service
public class PaymentService implements IPaymentService {
	
	@Autowired
    private PaymentRepository paymentRepository;

    @Autowired
    private GroupRepository groupRepository;

    @Autowired
    private GroupMemberRepository groupMemberRepository;

	@Override
	public Payment addExpense(Long groupId, Long paidByMemberId, Double amount, String description,MultipartFile bill, String notes) {
        // Group fetch
        Group group = groupRepository.findById(groupId)
                .orElseThrow(() -> new RuntimeException("Group not found"));

        // Member fetch
        GroupMember member = groupMemberRepository.findById(paidByMemberId)
                .orElseThrow(() -> new RuntimeException("Member not found"));

        // Payment object create
        Payment payment = new Payment();
        payment.setGroup(group);
        payment.setPaidBy(member);
        payment.setAmount(amount);
        payment.setDescription(description);
        try {
			payment.setBillimage(bill.getBytes());
		} catch (IOException e) {
			
			e.printStackTrace();
		}
        payment.setNotes(notes);
        
        
        
        return paymentRepository.save(payment);
    }

}
