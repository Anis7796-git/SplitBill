package com.skp.service;

import java.util.List;

import com.skp.dto.MemberBalanceDTO;

public interface IbalanceService {

	
	public List<MemberBalanceDTO> calculateBalances(Long groupId);
}
