package com.skp.paymentcontroller;

import java.io.IOException;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.skp.entity.Payment;
import com.skp.service.IPaymentService;




@Controller
@RequestMapping("/payments")
public class PaymentController {

   @Autowired private IPaymentService service;

    @PostMapping("/add")
    public String addExpense(
    		@RequestParam("groupId") Long groupId,
            @RequestParam("paidBy") Long paidByMemberId,
            @RequestParam("amount") Double amount,
            @RequestParam("description") String description,
            @RequestParam(value = "notes", required = false) String notes,
            @RequestParam(value = "bill", required = false) MultipartFile bill,
            Model model) throws IOException {

    	 System.err.println("========= REACHED CONTROLLER =========");
    	 if (bill != null && !bill.isEmpty()) {
    		 System.out.println("PaymentController.addExpense() constion ture image i s there");
    	 }else {
    		 System.err.println("PaymentController.addExpense() image is not there");
    	 }
    	 
    	
    	Payment payment= service.addExpense(groupId, paidByMemberId, amount, description, bill, notes);
    	
    	Long id = payment.getId();
    	
    	model.addAttribute("msg", "payment Successfully with "+id);
    	System.err.println("PaymentController.addExpense()"+"payment Successfully with "+id);
		return "redirect:/dashboardController/dashboard"; 
    }
}