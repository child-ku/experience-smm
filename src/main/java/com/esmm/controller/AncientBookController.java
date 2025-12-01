package com.esmm.controller;

import com.esmm.entity.AncientBook;
import com.esmm.service.AncientBookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/ancient-book")
public class AncientBookController {

    @Autowired
    private AncientBookService ancientBookService;

    @GetMapping("/list")
    public String list(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        List<AncientBook> ancientBooks = ancientBookService.findAll();
        model.addAttribute("ancientBooks", ancientBooks);
        return "ancient_book/list";
    }

    @GetMapping("/add")
    public String add(Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        model.addAttribute("ancientBook", new AncientBook());
        return "ancient_book/form";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        AncientBook ancientBook = ancientBookService.findById(id);
        model.addAttribute("ancientBook", ancientBook);
        return "ancient_book/form";
    }

    @PostMapping("/save")
    public String save(@ModelAttribute AncientBook ancientBook, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        ancientBookService.save(ancientBook);
        return "redirect:/ancient-book/list";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, HttpSession session) {
        if (session.getAttribute("user") == null) {
            return "redirect:/login";
        }
        ancientBookService.deleteById(id);
        return "redirect:/ancient-book/list";
    }
}
