package com.skp.entity;

import java.util.Set;

import com.skp.dto.GroupType;

import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Lob;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;


@Data
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name="user_groups")
@EqualsAndHashCode(exclude = "members")
public class Group {
	 @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    private Long id;
	    
	    @Column(nullable = false)
	    private String name;
	    
	    @Enumerated(EnumType.STRING)
	    @Column(nullable = false)
	    private GroupType type;
	    
	    @Column(name = "simplify_debts", nullable = false)
	    private boolean simplifyDebts;
	    
	    @Lob
	    private byte[] image;
	    
	    @OneToMany(mappedBy = "group", cascade = CascadeType.ALL, orphanRemoval = true)
	    private Set<GroupMember> members;

	    

	    @OneToMany(mappedBy = "group", cascade = CascadeType.ALL, orphanRemoval = true)
	    private Set<Payment> payments; // ADD THIS RELATION

	    
	    
	    private Long userId;
	    

	    @Override
	    public String toString() {
	        return "Group{" +
	                "id=" + id +
	                ", name='" + name + '\'' +
	                ", memberCount=" + (members != null ? members.size() : 0) +
	                ", paymentCount=" + (payments != null ? payments.size() : 0) +
	                '}';
	    }
	    
}
