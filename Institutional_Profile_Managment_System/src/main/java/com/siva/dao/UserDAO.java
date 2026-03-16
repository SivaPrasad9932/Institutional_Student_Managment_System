package com.siva.dao;

import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Properties;

import com.siva.pojo.Student;

import com.sun.net.httpserver.Request;

import jakarta.servlet.http.HttpSession;

public class UserDAO{

	private Student pojo;

	public UserDAO(Student pojo) {
		this.pojo=pojo;
	}



	public UserDAO() {
		// TODO Auto-generated constructor stub
	}



	String DBClS="oracle.jdbc.driver.OracleDriver";
	String DBPWD="1432";
	String DBURL="jdbc:oracle:thin:@localhost:1521:ORCL"; 
	String DBUSN="System";



	public void Loaddriver() throws ClassNotFoundException {
		//creating Connection loadind class
		Class.forName(DBClS);
		System.out.println("DRIVER LOADED");
	}



	public Connection getConnection() throws SQLException, ClassNotFoundException {
		System.out.println("UserDAO.getConnection()");
		Loaddriver();
		//getting connection
		Connection conn=DriverManager.getConnection(DBURL,DBUSN,DBPWD);
		return conn;
	}

	
	public String  AddMember(Student pojo) throws ClassNotFoundException, SQLException{
		System.out.println("UserDAO.AddMember()");
		this.pojo=pojo;
		//getting connection through factory method
		Connection conn=null;
		String result="";


		conn = getConnection();
		System.out.println("Connection is Created");
		//preparing query;
		String sql="insert into STUDENTS values(?,?,?,?,?,?,?,STUDENT_SEQ.NEXTVAL)";

		//PreparedStatement pstmt=conn.prepareStatement();
		PreparedStatement pstmt=conn.prepareStatement(sql);
		pstmt.setString(1,pojo.getName() );
		pstmt.setString(2, pojo.getPassword());
		pstmt.setString(3, pojo.getAddress());
		pstmt.setString(4, pojo.getEmail());
		pstmt.setDate(5, pojo.getDate());
		pstmt.setString(6, pojo.getCourse());
		pstmt.setLong(7, pojo.getMobile());
		boolean a= pstmt.execute();

		if(a) {
			result="Succuessfull";
		}else {
			result="Unsuccessfull";
		}
		if(conn!=null) {
			conn.close();
		}
		return result;
	}





	public ArrayList<Student> doLogin(String username,String password) {

		ArrayList<Student> list = new ArrayList<>();
		try {
			Connection con = getConnection();
			String sql = "SELECT * FROM STUDENTS WHERE NAME=? AND PASSWORD=?";
			PreparedStatement ps = con.prepareStatement(sql);
			ps.setString(1, username);
			ps.setString(2, password);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Student pojo=new Student();
				pojo.setName(rs.getString(1));
				pojo.setPassword(rs.getString(2));
				pojo.setAddress(rs.getString(3));
				pojo.setDOB(rs.getDate(5));
				pojo.setEmail(rs.getString(4));
				pojo.setCourse(rs.getString(6));
				pojo.setMobile(rs.getLong(7));
				pojo.setId(rs.getInt(8));

				list.add(pojo);
				System.out.println("Values are set to pojo account");
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}



	public List<Student> getAllStudents() throws ClassNotFoundException, SQLException {
		
		Connection con = getConnection();
		String sql = "SELECT * FROM STUDENTS order by ID";
		PreparedStatement ps = con.prepareStatement(sql);
		
		ResultSet rs = ps.executeQuery();
		List<Student> list=new ArrayList<>();

		while (rs.next()) {

			Student pojo=new Student();
			pojo.setName(rs.getString(1));
			pojo.setPassword(rs.getString(2));
			pojo.setAddress(rs.getString(3));
			pojo.setDOB(rs.getDate(5));
			pojo.setEmail(rs.getString(4));
			pojo.setCourse(rs.getString(6));
			pojo.setMobile(rs.getLong(7));
			pojo.setId(rs.getInt(8));

			list.add(pojo);
			System.out.println("Values are set to pojo account");
		}
	return list;
}
	
	
	public String doDelete(int id) throws ClassNotFoundException, SQLException {

	    Connection conn = getConnection();

	    final String sql1 = "DELETE FROM STUDENTS WHERE ID=?";
	    PreparedStatement pstmt = conn.prepareStatement(sql1);

	    pstmt.setInt(1, id);   // IMPORTANT

	    int result = pstmt.executeUpdate();   // correct method

	    if(result > 0) {
	        return "Successfull";
	    }

	    return "Unsuccessfull";
	}
	
	
	
	
	
	public String doUpdate(Student s) throws Exception {
		
		System.out.println("doUpdate");

		Connection conn = getConnection();

		String sql =
		"UPDATE STUDENTS SET NAME=?, ADDRESS=?, COURSE=?, EMAIL=?, DOB=?, PHONE=? WHERE ID=?";
		 PreparedStatement ps = conn.prepareStatement(sql);

		    ps.setString(1, s.getName());
		    ps.setString(2, s.getAddress());
		    ps.setString(3, s.getCourse());
		    ps.setString(4, s.getEmail());
		    ps.setDate(5, s.getDate());
		    ps.setLong(6, s.getMobile());
		    ps.setInt(7, s.getId());

		    int result = ps.executeUpdate();   // important change

		    if(result > 0) {
		        return "Successfull";
		    }

		    return "Unsuccessfull";
		}

	public Student getStudentById(int id) throws SQLException, ClassNotFoundException {
		Connection con = getConnection();
		String sql = "SELECT * FROM STUDENTS WHERE ID=?";
		
		PreparedStatement ps = con.prepareStatement(sql);
		ps.setInt(1, id);
		
		ResultSet rs = ps.executeQuery();
		Student ss=new Student();

		while (rs.next()) {

			
			ss.setName(rs.getString(1));
			ss.setPassword(rs.getString(2));
			ss.setAddress(rs.getString(3));
			ss.setDOB(rs.getDate(5));
			ss.setEmail(rs.getString(4));
			ss.setCourse(rs.getString(6));
			ss.setMobile(rs.getLong(7));
			ss.setId(rs.getInt(8));

			
			System.out.println("Values are set to pojo account");
		}
	return ss;
	}
	
	
}









