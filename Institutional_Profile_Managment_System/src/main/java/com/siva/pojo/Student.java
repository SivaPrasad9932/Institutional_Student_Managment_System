package com.siva.pojo;

import java.sql.Date;
import java.time.LocalDate;



public class Student{

	@Override
	public String toString() {
		return "Student [Name=" + Name + ", Id=" + Id + ", Password=" + Password + ", Email=" + Email + ", Address="
				+ Address + ", Course=" + Course + ", Mobile=" + Mobile + ", date=" + date + ", DOB=" + DOB + "]";
	}

	public int getId() {
		return Id;
	}

	public void setId(int id) {
		Id = id;
	}
    
	
	private String Name ;
	private int Id;
	private String Password;
	private String Email;
	private String Address;
	private String Course;
	private long Mobile;
	private Date date;
	private String DOB;
	//feeling very complicated do carefully
	
	
	

	public Date getDate() {
		return date;
	}

	public void setDate(String date) {
		this.date = Date.valueOf(date);
	}



	public String getDOB() {
		return DOB;
	}

	public void setDOB(java.sql.Date dOB) {
		this.DOB= dOB.toString();
	}















	public long getMobile() {
		return Mobile;
	}

	public void setMobile(long mobile) {
		Mobile = mobile;
	}

	public String getName() {
		return Name;
	}
	public void setName(String name) {
		Name = name;
	}
	public String getPassword() {
		return Password;
	}
	public void setPassword(String password) {
		Password = password;
	}
	public String getEmail() {
		return Email;
	}
	public void setEmail(String email) {
		Email = email;
	}
	public String getAddress() {
		return Address;
	}
	public void setAddress(String address) {
		Address = address;
	}
	public String getCourse() {
		return Course;
	}
	public void setCourse(String course) {
		Course = course;
	}






}