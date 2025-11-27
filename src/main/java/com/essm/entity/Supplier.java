package com.essm.entity;

import lombok.Data;

@Data
public class Supplier {
    private Integer id;
    private String name;
    private String contactPerson;
    private String contactPhone;
    private String address;
}