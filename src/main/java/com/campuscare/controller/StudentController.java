package com.campuscare.controller;

import com.campuscare.model.Student;
import com.campuscare.service.StudentService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
@Controller
public class StudentController {

    @Autowired
    private StudentService studentService;

    // Show Student Registration Page
    @GetMapping("/student/register")
    public String showRegisterPage() {
        return "student-register";
    }

    // Register Student
    @PostMapping("/student/register")
    public String registerStudent(@ModelAttribute Student student,
                                  Model model) {

        boolean registered = studentService.register(student);

        if (!registered) {
            model.addAttribute("error", "Email already registered!");
            return "student-register";
        }

        return "redirect:/student/login";
    }

    // Show Student Login Page
    @GetMapping("/student/login")
    public String showLoginPage() {
        return "student-login";
    }

    // Student Login
    @PostMapping("/student/login")
    public String loginStudent(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        Student student = studentService.login(email, password);

        if (student == null) {
            model.addAttribute("error", "Invalid email or password!");
            return "student-login";
        }

        session.setAttribute("student", student);

        return "redirect:/";
    }

    // Student Logout
    @GetMapping("/student/logout")
    public String logoutStudent(HttpSession session) {

        session.invalidate();

        return "redirect:/student/login";
    }
}