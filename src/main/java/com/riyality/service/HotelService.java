package com.riyality.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.riyality.entity.Hotel;
import com.riyality.repository.HotelRepository;

@Service
public class HotelService {

	@Autowired
	private HotelRepository hotelRepository;

	public boolean addHotel(Hotel hotel) {

		try {
			hotel.setStatus("active"); 
           hotelRepository.save(hotel);
           return true;
		} catch (Exception e) {
			e.printStackTrace();
			return false;
		}
	}


	
	
	public Hotel findById(int id) {
	    Optional<Hotel> hotel = hotelRepository.findById(id);
	    return hotel.orElse(null);
	}


	public  boolean updateHotel(Hotel hotel) {
	
		if (hotel != null) {
			hotel.setStatus("active"); 
			hotelRepository.save(hotel);
			return true;
		} else {
			return false;
		}
	}

	

	
	 public boolean deactivateHotel(int id) {
	        Optional<Hotel> hotelOptional = hotelRepository.findById(id);
	        if (hotelOptional.isPresent()) {
	            Hotel hotel = hotelOptional.get();
	            hotel.setStatus("inactive"); 
	            hotelRepository.save(hotel); 
	            return true;
	        }
	        return false; 
	    }

	    public List<Hotel> getActiveHotels() {
	    	
	        return hotelRepository.findByStatus("active"); 
	    }
	
}

	

	

