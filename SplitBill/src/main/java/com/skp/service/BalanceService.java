package com.skp.service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.skp.dto.MemberBalanceDTO;
import com.skp.entity.Group;
import com.skp.entity.GroupMember;
import com.skp.entity.Payment;
import com.skp.entity.Settlement;
import com.skp.repostory.GroupRepository;

@Service
public class BalanceService {

    @Autowired
    private GroupRepository groupRepository;

    public List<MemberBalanceDTO> calculateBalances(Long groupId) {

        Group group = groupRepository.findById(groupId)
                .orElseThrow(() -> new RuntimeException("Group not found"));

        List<GroupMember> members = new ArrayList<>(group.getMembers());

        // 1. Total amount paid in the group
        double totalPaid = group.getPayments().stream()
                .mapToDouble(Payment::getAmount)
                .sum();

        // 2. Share per member
        double sharePerMember = totalPaid / members.size();

        // 3. Track amount paid by each member
        Map<Long, Double> amountPaidMap = new HashMap<>();
        for (GroupMember member : members) {
            double paid = group.getPayments().stream()
                    .filter(p -> p.getPaidBy().getId().equals(member.getId()))
                    .mapToDouble(Payment::getAmount)
                    .sum();
            amountPaidMap.put(member.getId(), paid);
        }

        // 4. Apply settlements
        for (Payment payment : group.getPayments()) {
            for (Settlement settlement : payment.getSettlements()) {
                // Settlement: fromMember pays to toMember
                amountPaidMap.put(settlement.getFromMember().getId(),
                        amountPaidMap.get(settlement.getFromMember().getId()) + settlement.getAmount());

                amountPaidMap.put(settlement.getToMember().getId(),
                        amountPaidMap.get(settlement.getToMember().getId()) - settlement.getAmount());
            }
        }

        // 5. Prepare result
        List<MemberBalanceDTO> balances = new ArrayList<>();
        for (GroupMember member : members) {
            double paidAmount = amountPaidMap.getOrDefault(member.getId(), 0.0);
            double balance = paidAmount - sharePerMember;

            if (balance >= 0) {
                balances.add(new MemberBalanceDTO(member.getId(), member.getName(), balance, 0.0));
            } else {
                balances.add(new MemberBalanceDTO(member.getId(), member.getName(), 0.0, Math.abs(balance)));
            }
        }

        return balances;
    }
}
