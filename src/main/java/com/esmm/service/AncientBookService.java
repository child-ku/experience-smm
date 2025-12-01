package com.esmm.service;

import com.esmm.entity.AncientBook;
import java.util.List;

public interface AncientBookService {
    List<AncientBook> findAll();
    AncientBook findById(Long id);
    AncientBook save(AncientBook ancientBook);
    void deleteById(Long id);
}
