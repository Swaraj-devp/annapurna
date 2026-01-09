package com.riyality.repository;

import java.util.List;

import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;

import com.riyality.entity.Hotel;

@Repository
public interface HotelRepository extends CrudRepository<Hotel, Integer> {
	
	List<Hotel> findByStatus(String status);
	
	
}
