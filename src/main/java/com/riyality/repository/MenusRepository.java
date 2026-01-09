package com.riyality.repository;


import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.riyality.entity.Menus;

@Repository
public interface MenusRepository extends JpaRepository<Menus, Long> {
}
