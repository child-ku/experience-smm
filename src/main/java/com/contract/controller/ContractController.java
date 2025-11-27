package com.contract.controller;

import com.contract.entity.Contract;
import com.contract.service.ContractService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
@RequestMapping("/contract")
public class ContractController {

    @Autowired
    private ContractService contractService;

    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String list(Model model) {
        List<Contract> contracts = contractService.findAll();
        model.addAttribute("contracts", contracts);
        return "contract/list";
    }

    @RequestMapping(value = "/add", method = RequestMethod.GET)
    public String add() {
        return "contract/add";
    }

    @RequestMapping(value = "/add", method = RequestMethod.POST)
    public String add(Contract contract) {
        contractService.save(contract);
        return "redirect:/contract/list";
    }

    @RequestMapping(value = "/edit", method = RequestMethod.GET)
    public String edit(@RequestParam("id") Integer id, Model model) {
        Contract contract = contractService.findById(id);
        model.addAttribute("contract", contract);
        return "contract/edit";
    }

    @RequestMapping(value = "/edit", method = RequestMethod.POST)
    public String edit(Contract contract) {
        contractService.update(contract);
        return "redirect:/contract/list";
    }

    @RequestMapping(value = "/view", method = RequestMethod.GET)
    public String view(@RequestParam("id") Integer id, Model model) {
        Contract contract = contractService.findById(id);
        model.addAttribute("contract", contract);
        return "contract/view";
    }

    @RequestMapping(value = "/delete", method = RequestMethod.GET)
    public String delete(@RequestParam("id") Integer id) {
        contractService.delete(id);
        return "redirect:/contract/list";
    }
}