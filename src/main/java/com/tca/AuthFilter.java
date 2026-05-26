package com.tca;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter({"/DisplayStudent", "/AddStudent", "/UpdateStudent", "/DeleteStudent"})
public class AuthFilter implements Filter {

    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        HttpSession session = req.getSession(false);

        if(session != null && session.getAttribute("admin") != null) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect("Login.jsp");
        }
    }
}