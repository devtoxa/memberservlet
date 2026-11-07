package com.member.controller;

import java.io.IOException;

import com.member.model.Member;
import com.member.model.MemberDAO;
import com.member.model.MemberDAOImpl;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class MemberController
 */
@WebServlet("/member/register")
public class MemberController extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
		rd.forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String userid = request.getParameter("userid");
		String phone = request.getParameter("phone");
		String pwd = request.getParameter("pwd");
		int admin = Integer.parseInt(request.getParameter("admin"));
		Member member = new Member();
		member.setName(name);
		member.setEmail(email);
		member.setUserid(userid);
		member.setPhone(phone);
		member.setPwd(pwd);
		member.setAdmin(admin);
		MemberDAO memberDAO = MemberDAOImpl.getInstance();
		memberDAO.register(member);
	}

}
