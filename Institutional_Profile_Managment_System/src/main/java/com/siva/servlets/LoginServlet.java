package com.siva.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.websocket.Session;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.ResultSetMetaData;
import java.util.ArrayList;

import com.siva.dao.UserDAO;
import com.siva.listeners.*;
import com.siva.pojo.Student;


/**
 * Servlet implementation class UserServlet2
 */
@WebServlet("/Loginuser")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	UserDAO dao=new UserDAO();
       
    /**
     * @see HttpServlet#HttpServlet() 
     */
   

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		 
		
		
		// Get existing session (do NOT create new)
	    HttpSession session = request.getSession();

	    if (session != null) {
	    	session.setAttribute("name", request.getParameter("username"));
	    	session.setAttribute("password", request.getParameter("password"));
	    	
	    	String username=(String) session.getAttribute("name");
	    	String password=(String) session.getAttribute("password");
	    	
		
	      ArrayList<Student> list=dao.doLogin(username,password);
	      System.out.println(" "+list.toString()+" User logged in is"+session.getAttribute("name"));
	      
	      request.setAttribute("students", list);
	      request.getRequestDispatcher("ShowDetails.jsp")
	             .forward(request, response);
	     
		
		
	}

}}
