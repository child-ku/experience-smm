package com.esmm.controller;

import com.esmm.entity.AncientBook;
import com.esmm.service.AncientBookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/ancient-book")
public class AncientBookController {
    @Autowired
    private AncientBookService ancientBookService;

    // 古籍列表页面
    @GetMapping("/list")
    public String list(Model model) {
        List<AncientBook> ancientBooks = ancientBookService.findAll();
        model.addAttribute("ancientBooks", ancientBooks);
        return "ancient-book/list";
    }

    // 古籍详情页面
    @GetMapping("/detail/{id}")
    public String detail(@PathVariable Long id, Model model) {
        Optional<AncientBook> ancientBookOptional = ancientBookService.findById(id);
        if (ancientBookOptional.isPresent()) {
            model.addAttribute("ancientBook", ancientBookOptional.get());
            return "ancient-book/detail";
        } else {
            model.addAttribute("error", "古籍不存在");
            return "error";
        }
    }

    // 添加古籍页面
    @GetMapping("/add")
    public String add(Model model) {
        model.addAttribute("ancientBook", new AncientBook());
        return "ancient-book/add";
    }

    // 保存古籍
    @PostMapping("/save")
    public String save(@ModelAttribute AncientBook ancientBook) {
        ancientBookService.save(ancientBook);
        return "redirect:/ancient-book/list";
    }

    // 编辑古籍页面
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model) {
        Optional<AncientBook> ancientBookOptional = ancientBookService.findById(id);
        if (ancientBookOptional.isPresent()) {
            model.addAttribute("ancientBook", ancientBookOptional.get());
            return "ancient-book/edit";
        } else {
            model.addAttribute("error", "古籍不存在");
            return "error";
        }
    }

    // 更新古籍
    @PostMapping("/update")
    public String update(@ModelAttribute AncientBook ancientBook) {
        ancientBookService.update(ancientBook);
        return "redirect:/ancient-book/list";
    }

    // 删除古籍
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        ancientBookService.deleteById(id);
        return "redirect:/ancient-book/list";
    }

    // 搜索古籍
    @GetMapping("/search")
    public String search(@RequestParam(required = false) String title,
                          @RequestParam(required = false) String author,
                          @RequestParam(required = false) String culturalLevel,
                          @RequestParam(required = false) String digitizationStatus,
                          Model model) {
        List<AncientBook> ancientBooks = ancientBookService.advancedSearch(title, author, culturalLevel, digitizationStatus);
        model.addAttribute("ancientBooks", ancientBooks);
        // 传递搜索参数回页面，以便用户看到当前的搜索条件
        model.addAttribute("title", title);
        model.addAttribute("author", author);
        model.addAttribute("culturalLevel", culturalLevel);
        model.addAttribute("digitizationStatus", digitizationStatus);
        return "ancient-book/list";
    }
}