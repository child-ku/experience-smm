package com.esmm.service;

import com.esmm.entity.User;
import java.util.List;

public interface UserService {
    User findByUsername(String username);
    User save(User user);
    User findById(Long id);
    List<User> findAll();
    void deleteById(Long id);
}
