package com.riyality.repository;

import java.util.Optional;
import org.springframework.data.repository.CrudRepository;
import org.springframework.stereotype.Repository;
import com.riyality.entity.Login;

@Repository
public interface UserRepository extends CrudRepository<Login, Integer> {
    Optional<Login> findByUsernameAndPassword(String username, String password);
}
