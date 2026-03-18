package com.TreckTrack.bin;

import java.sql.Date;
import java.sql.Time;

public class Trekker {
	

	private int id;
	
	private String name;
	
	private String city;
	
	private String address;
	
	private String adhar;
	
	private String contact;
	
	private String email;
	
	private String pass;
	
	private Date registration_date;
	
	private Time registration_time;
	
	private String img;
	
	private java.sql.Date loginDate;
	
	
	private java.sql.Time loginTime;
	
	private java.sql.Date logoutDate;
	
	
	private java.sql.Time logoutTime;
	
	private String country;
	
	private String state;
	
	private String pincode;
	

	public String getImg() {
		return img;
	}

	public void setImg(String img) {
		this.img = img;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getCity() {
		return city;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getAdhar() {
		return adhar;
	}

	public void setAdhar(String adhar2) {
		this.adhar = adhar2;
	}

	public String getContact() {
		return contact;
	}

	public void setContact(String contact2) {
		this.contact = contact2;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPass() {
		return pass;
	}

	public void setPass(String pass) {
		this.pass = pass;
	}

	public Date getRegistration_date() {
		return registration_date;
	}

	public void setRegistration_date(Date registration_date) {
		this.registration_date = registration_date;
	}

	public Time getRegistration_time() {
		return registration_time;
	}

	public void setRegistration_time(Time registration_time) {
		this.registration_time = registration_time;
	}

	public java.sql.Date getLoginDate() {
		return loginDate;
	}

	public void setLoginDate(java.sql.Date loginDate) {
		this.loginDate = loginDate;
	}

	public java.sql.Time getLoginTime() {
		return loginTime;
	}

	public void setLoginTime(java.sql.Time loginTime) {
		this.loginTime = loginTime;
	}

	public java.sql.Date getLogoutDate() {
		return logoutDate;
	}

	public void setLogoutDate(java.sql.Date logoutDate) {
	    this.logoutDate = logoutDate;
	}


	public java.sql.Time getLogoutTime() {
		return logoutTime;
	}

	public void setLogoutTime(java.sql.Time logoutTime) {
		this.logoutTime = logoutTime;
	}

	public String getCountry() {
		return country;
	}

	public void setCountry(String country) {
		this.country = country;
	}

	public String getState() {
		return state;
	}

	public void setState(String state) {
		this.state = state;
	}

	public String getPincode() {
		return pincode;
	}

	public void setPincode(String pincode) {
		this.pincode = pincode;
	}
	

	
	
}
