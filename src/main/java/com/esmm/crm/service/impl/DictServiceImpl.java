package com.esmm.crm.service.impl;

import com.esmm.crm.entity.DictCustomerType;
import com.esmm.crm.entity.DictIndustry;
import com.esmm.crm.repository.DictCustomerTypeRepository;
import com.esmm.crm.repository.DictIndustryRepository;
import com.esmm.crm.service.DictService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DictServiceImpl implements DictService {

    @Autowired
    private DictCustomerTypeRepository customerTypeRepository;

    @Autowired
    private DictIndustryRepository industryRepository;

    @Override
    public List<DictCustomerType> getActiveCustomerTypes() {
        return customerTypeRepository.findByStatusOrderBySortOrderAsc(1);
    }

    @Override
    public List<DictIndustry> getActiveIndustries() {
        return industryRepository.findByStatusOrderBySortOrderAsc(1);
    }
}
