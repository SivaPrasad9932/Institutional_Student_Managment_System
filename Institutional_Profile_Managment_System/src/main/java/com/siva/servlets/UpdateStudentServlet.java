package com.siva.servlets;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Stack;

import com.siva.dao.UserDAO;
import com.siva.pojo.Student;

/**
 * Servlet implementation class UpdateStudentServlet
 */
@WebServlet("/UpdateStudentServlet")
public class UpdateStudentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateStudentServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		
	}
	

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response)
			throws ServletException, IOException {
		
        Student po = new Student();
    	
    	//getting values from request object
    	
        int id = Integer.parseInt(request.getParameter("id"));
		po.setId(id);
        po.setName(request.getParameter("name"));
        po.setPassword(request.getParameter("password"));
    	po.setAddress(request.getParameter("address"));
    	po.setEmail(request.getParameter("email"));
    	po.setDate(request.getParameter("dob"));
    	po.setCourse(request.getParameter("course"));
    	
    	String phoneStr = request.getParameter("mobile");
        Long phone = Long.parseLong(phoneStr);
        po.setMobile(phone);
    	
        
        
        UserDAO dao=new UserDAO();

		try {
			String Messege=dao.doUpdate(po);
			if(Messege.equals("Successfull")) {

	            // IMPORTANT: fetch updated student list
	            List<Student> students = dao.getAllStudents();

	            // send list to JSP
	            request.setAttribute("students", students);

	            RequestDispatcher rs =
	                    request.getRequestDispatcher("ShowAllStudents.jsp");

	            rs.forward(request, response);
	        }

			
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		

		}
}