package com.siva.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.time.LocalDate;

import com.siva.dao.UserDAO;
import com.siva.pojo.Student;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


@WebServlet("/user")
public class RegisterServlet extends HttpServlet {
	
	public RegisterServlet() {
		System.out.println("UserServlet.UserServlet()");
	}

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
    	
    	System.out.println("UserServlet.doGet()");
  }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
    	System.out.println("UserServlet.doPost()");
    	LocalDate date;
    	Student po = new Student();
    	
    	//getting values from request object
    	
        
        po.setName(req.getParameter("name"));
        po.setPassword(req.getParameter("password"));
    	po.setAddress(req.getParameter("address"));
    	po.setEmail(req.getParameter("email"));
    	po.setDate(req.getParameter("dob"));
    	po.setCourse(req.getParameter("course"));
    	
    	String phoneStr = req.getParameter("phone");
        Long phone = Long.parseLong(phoneStr);
        po.setMobile(phone);
    	
        
        
        UserDAO dao=new UserDAO(po);
        
        String msg = null;
		try {
			msg = dao.AddMember(po);
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
        if(msg.equalsIgnoreCase(msg)) {
        	RequestDispatcher rs=req.getRequestDispatcher("succuess.jsp");
        	rs.forward(req, resp);
        }else {
        	RequestDispatcher rs=req.getRequestDispatcher("error.jsp");
        	rs.forward(req, resp);
        }
    }
    
    
    public void doAdminLogin() {
    	
    }
    
    	
    	
    	
    
}
