package com.hazard.service;

import com.hazard.entity.User;

public interface UserService {

    User findByUsername(String username);

    User save(User user);

}
