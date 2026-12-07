package com.campuscare.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class AdminController {
    private final String ADMIN_EMAIL =
            System.getenv("ADMIN_EMAIL");

    private final String ADMIN_PASSWORD =
            System.getenv("ADMIN_PASSWORD");
    // Show Admin Login Page
    @GetMapping("/admin/login")
    public String showAdminLoginPage(HttpSession session) {

        if (Boolean.TRUE.equals(session.getAttribute("admin"))) {
            return "redirect:/admin/complaints";
        }
        return "admin-login";
    }
    // Admin Login
    @PostMapping("/admin/login")
    public String adminLogin(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        if (ADMIN_EMAIL != null &&
                ADMIN_PASSWORD != null &&
                ADMIN_EMAIL.equals(email) &&
                ADMIN_PASSWORD.equals(password)) {

            session.setAttribute("admin", true);

            return "redirect:/admin/complaints";
        }
        model.addAttribute("error",
                "Invalid admin email or password!");
        return "admin-login";
    }
    // Admin Logout
    @GetMapping("/admin/logout")
    public String adminLogout(HttpSession session) {
        session.removeAttribute("admin");
        return "redirect:/admin/login";
    }
}