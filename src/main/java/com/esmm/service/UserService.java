package com.esmm.service;

import com.esmm.entity.User;

public interface UserService {

    User findByUsername(String username);

    User save(User user);

    User findById(Long id);
}
