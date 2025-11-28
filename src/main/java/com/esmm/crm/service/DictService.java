package com.esmm.crm.service;

import com.esmm.crm.entity.DictCustomerType;
import com.esmm.crm.entity.DictIndustry;

import java.util.List;

public interface DictService {
    List<DictCustomerType> getActiveCustomerTypes();
    List<DictIndustry> getActiveIndustries();
}
