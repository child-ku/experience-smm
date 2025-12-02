package com.esmm.init;

import com.esmm.entity.Customer;
import com.esmm.entity.Order;
import com.esmm.entity.User;
import com.esmm.repository.CustomerRepository;
import com.esmm.repository.OrderRepository;
import com.esmm.repository.UserRepository;
import com.esmm.shiro.CustomRealm;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;

import java.util.Date;

@Component
public class DataInitializer implements ApplicationRunner {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private CustomerRepository customerRepository;

    @Autowired
    private OrderRepository orderRepository;

    @Override
    public void run(ApplicationArguments args) throws Exception {
        // 初始化管理员账号
        if (userRepository.findByUsername("admin") == null) {
            User admin = new User();
            admin.setUsername("admin");
            admin.setPassword(CustomRealm.md5("admin"));
            admin.setRole("admin");
            userRepository.save(admin);
        }

        // 初始化测试客户
        if (customerRepository.findByPhone("13800138000") == null) {
            Customer customer = new Customer();
            customer.setName("张三");
            customer.setPhone("13800138000");
            customer.setAddress("北京市朝阳区建国路88号");
            customer.setFloor("15层");
            customer.setPreferredBrand("农夫山泉");
            customer.setCreditLimit(500.0);
            customer.setSpecialNotes("只放门口，不要敲门");
            customerRepository.save(customer);

            // 初始化测试订单
            Order order = new Order();
            order.setCustomer(customer);
            order.setBrand("农夫山泉");
            order.setQuantity(10);
            order.setAmount(200.0);
            order.setStatus(Order.OrderStatus.COMPLETED);
            order.setReturnBottles(5);
            order.setExchangeBottles(0);
            order.setOrderNotes("请在工作日配送");
            order.setCreateTime(new Date());
            order.setUpdateTime(new Date());
            orderRepository.save(order);
        }
    }
}
