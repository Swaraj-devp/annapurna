package com.riyality.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.riyality.entity.Menus;
import com.riyality.repository.MenusRepository;

@Service
public class MenuService {

    @Autowired
    private MenusRepository menusRepository;

    public void addMenu(Menus menu) {
        menusRepository.save(menu);
    }

	public List<Menus> allMenus() {
		
		return menusRepository.findAll();
	}
}
