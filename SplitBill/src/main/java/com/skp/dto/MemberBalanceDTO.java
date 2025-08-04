package com.skp.dto;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class MemberBalanceDTO {
    private Long memberId;
    private String memberName;
    private Double amountToReceive; // Positive amount means member will get
    private Double amountToPay;     // Positive amount means member will pay
}