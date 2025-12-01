package com.esmm.action;

import com.opensymphony.xwork2.ActionSupport;

/**
 * 首页Action
 */
public class IndexAction extends ActionSupport {
    
    private static final long serialVersionUID = 1L;
    
    /**
     * 跳转到首页
     */
    public String index() {
        return SUCCESS;
    }
    
    /**
     * 跳转到主页面内容
     */
    public String main() {
        return SUCCESS;
    }
}