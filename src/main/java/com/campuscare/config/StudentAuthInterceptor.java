package com.campuscare.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.web.servlet.HandlerInterceptor;

public class StudentAuthInterceptor implements HandlerInterceptor {
    @Override
    public boolean preHandle(HttpServletRequest request,
                             HttpServletResponse response,
                             Object handler) throws Exception {

        HttpSession session = request.getSession(false);

        // Allow access if either student or admin is logged in
        if (session == null ||
                (session.getAttribute("student") == null &&
                        !Boolean.TRUE.equals(session.getAttribute("admin")))) {

            response.sendRedirect(
                    request.getContextPath() + "/student/login"
            );
            return false;
        }
        return true;
    }
}