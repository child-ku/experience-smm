package com.esmm.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class IndexController {

    /**
     * 跳转到首页
     * @return 首页
     */
    @GetMapping("/index")
    public String index() {
        return "index"; // 对应的Thymeleaf模板路径
    }

    /**
     * 跳转到未授权页面
     * @return 未授权页面
     */
    @GetMapping("/unauthorized")
    public String unauthorized() {
        return "unauthorized"; // 对应的Thymeleaf模板路径
    }

}