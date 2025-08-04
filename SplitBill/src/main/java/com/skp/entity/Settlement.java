package com.skp.entity;

import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDateTime;

@Entity
@Table(name = "settlements")
@Data
@AllArgsConstructor
@NoArgsConstructor
@EqualsAndHashCode(exclude = {"payment", "fromMember", "toMember"})
public class Settlement {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "payment_id", nullable = false)
    private Payment payment; 
    
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "from_member", nullable = false)
    private GroupMember fromMember; // Kisne settlement kiya

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "to_member", nullable = false)
    private GroupMember toMember; 

    @Column(nullable = false)
    private Double amount;

    @Column(nullable = false)
    private LocalDateTime date = LocalDateTime.now();
}
