package com.skp.entity;

import java.time.LocalDateTime;
import java.util.Set;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.Lob;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Entity
@Table(name = "payments")
@Data
@AllArgsConstructor
@NoArgsConstructor
@EqualsAndHashCode(exclude = {"group", "paidBy", "settlements"})
public class Payment {
	 @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    private Long id;

	    @ManyToOne(fetch = FetchType.LAZY)
	    @JoinColumn(name = "group_id", nullable = false)
	    private Group group; 

	    @ManyToOne(fetch = FetchType.LAZY)
	    @JoinColumn(name = "paid_by", nullable = false)
	    private GroupMember paidBy; 

	    @Column(nullable = false)
	    private Double amount;

	    private String description;

	    
	    @Lob
	    private byte[] billimage;
	    
	    private String notes;
	    
	    @Column(nullable = false)
	    private LocalDateTime createdDate = LocalDateTime.now();

	    @OneToMany(mappedBy = "payment", cascade = CascadeType.ALL, orphanRemoval = true)
	    private Set<Settlement> settlements; // Payment se related settlements

		
	}