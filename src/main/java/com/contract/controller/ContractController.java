package com.contract.controller;

import com.contract.model.Contract;
import com.contract.model.User;
import com.contract.service.ContractService;
import com.contract.service.ContractAttachmentService;
import org.apache.shiro.SecurityUtils;
import org.apache.shiro.authz.annotation.RequiresPermissions;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@Controller
@RequestMapping("/contract")
public class ContractController {

    @Autowired
    private ContractService contractService;

    @Autowired
    private ContractAttachmentService attachmentService;

    @RequiresPermissions("contract:list")
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String list(Model model) {
        User currentUser = (User) SecurityUtils.getSubject().getPrincipal();
        List<Contract> contracts;

        // 根据用户角色获取不同的合同列表
        if (currentUser.getRoles() != null) {
            for (com.contract.model.Role role : currentUser.getRoles()) {
                if ("系统管理员".equals(role.getName())) {
                    contracts = contractService.findAllContracts();
                    model.addAttribute("contracts", contracts);
                    return "contract/list";
                } else if ("部门经理".equals(role.getName())) {
                    contracts = contractService.findContractsByDepartment(currentUser.getDepartment());
                    model.addAttribute("contracts", contracts);
                    return "contract/list";
                } else if ("业务人员".equals(role.getName())) {
                    contracts = contractService.findContractsByCreatorId(currentUser.getId());
                    model.addAttribute("contracts", contracts);
                    return "contract/list";
                } else if ("法务人员".equals(role.getName()) || "财务人员".equals(role.getName())) {
                    contracts = contractService.findContractsByStatus("审批中");
                    model.addAttribute("contracts", contracts);
                    return "contract/list";
                } else if ("只读用户".equals(role.getName())) {
                    contracts = contractService.findContractsByDepartment(currentUser.getDepartment());
                    model.addAttribute("contracts", contracts);
                    return "contract/list";
                }
            }
        }

        return "contract/list";
    }

    @RequiresPermissions("contract:add")
    @RequestMapping(value = "/add", method = RequestMethod.GET)
    public String add() {
        return "contract/add";
    }

    @RequiresPermissions("contract:add")
    @RequestMapping(value = "/add", method = RequestMethod.POST)
    public String doAdd(Contract contract, @RequestParam("attachments") MultipartFile[] attachments) {
        User currentUser = (User) SecurityUtils.getSubject().getPrincipal();
        contract.setCreatorId(currentUser.getId());
        contract.setStatus("草稿");
        contractService.saveContract(contract);

        // 上传附件
        if (attachments != null && attachments.length > 0) {
            for (MultipartFile file : attachments) {
                if (!file.isEmpty()) {
                    attachmentService.uploadAttachment(contract.getId(), file, currentUser.getId());
                }
            }
        }

        return "redirect:/contract/list";
    }

    @RequiresPermissions("contract:edit")
    @RequestMapping(value = "/edit/{id}", method = RequestMethod.GET)
    public String edit(@PathVariable("id") Integer id, Model model) {
        Contract contract = contractService.findContractById(id);
        model.addAttribute("contract", contract);
        return "contract/edit";
    }

    @RequiresPermissions("contract:edit")
    @RequestMapping(value = "/edit", method = RequestMethod.POST)
    public String doEdit(Contract contract, @RequestParam("attachments") MultipartFile[] attachments) {
        User currentUser = (User) SecurityUtils.getSubject().getPrincipal();
        contractService.updateContract(contract);

        // 上传新附件
        if (attachments != null && attachments.length > 0) {
            for (MultipartFile file : attachments) {
                if (!file.isEmpty()) {
                    attachmentService.uploadAttachment(contract.getId(), file, currentUser.getId());
                }
            }
        }

        return "redirect:/contract/list";
    }

    @RequiresPermissions("contract:delete")
    @RequestMapping(value = "/delete/{id}", method = RequestMethod.GET)
    public String delete(@PathVariable("id") Integer id) {
        contractService.deleteContract(id);
        return "redirect:/contract/list";
    }

    @RequiresPermissions("contract:approve")
    @RequestMapping(value = "/approve/{id}", method = RequestMethod.GET)
    public String approve(@PathVariable("id") Integer id, Model model) {
        Contract contract = contractService.findContractById(id);
        model.addAttribute("contract", contract);
        return "contract/approve";
    }

    @RequiresPermissions("contract:approve")
    @RequestMapping(value = "/approve", method = RequestMethod.POST)
    public String doApprove(@RequestParam("contractId") Integer contractId,
                            @RequestParam("opinion") String opinion,
                            @RequestParam("result") String result) {
        User currentUser = (User) SecurityUtils.getSubject().getPrincipal();
        contractService.approveContract(contractId, currentUser.getId(), opinion, result);
        return "redirect:/contract/list";
    }

    @RequiresPermissions("contract:list")
    @RequestMapping(value = "/view/{id}", method = RequestMethod.GET)
    public String view(@PathVariable("id") Integer id, Model model) {
        Contract contract = contractService.findContractById(id);
        model.addAttribute("contract", contract);
        return "contract/view";
    }

    @RequiresPermissions("contract:edit")
    @RequestMapping(value = "/submit/{id}", method = RequestMethod.GET)
    public String submit(@PathVariable("id") Integer id) {
        contractService.submitForApproval(id);
        return "redirect:/contract/list";
    }
}