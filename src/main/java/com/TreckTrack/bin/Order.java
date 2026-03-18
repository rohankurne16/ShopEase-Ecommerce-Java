package com.TreckTrack.bin;

import java.sql.Date;
import java.sql.Timestamp;
import java.util.ArrayList;


public class Order {
	
	   	private int id;
	   	
	    private int userId;    
	    
	    private String fullName; 
	    
	    private String email;   
	    
	    private String contact;  
	    
	    private String address; 
	    
	    private String city;  
	    
	    private String state;  
	    
	    private String country;
	    
	    private String zipCode; 
	    
	    private double totalAmount;
	    
	    private String status;  
	    
	    private Date orderDate;
	    
		public String paymentMethod;
		
		private String image; 
		
		public String getImage() {
			return image;
		}

		public void setImage(String image) {
			this.image = image;
		}
		private ArrayList<Product> products = new ArrayList<>();
		
		
		

		
		public ArrayList<Product> getProducts() {
			return products;
		}

		public void setProducts(ArrayList<Product> products) {
			this.products = products;
		}

		public int getId() {
			return id;
		}
		
		public String getPaymentMethod() {
			return paymentMethod;
		}

		public void setPaymentMethod(String paymentMethod) {
			this.paymentMethod = paymentMethod;
		}

		public void setId(int id) {
			this.id = id;
		}
		public int getUserId() {
			return userId;
		}
		public void setUserId(int userId) {
			this.userId = userId;
		}
		public String getFullName() {
			return fullName;
		}
		public void setFullName(String fullName) {
			this.fullName = fullName;
		}
		public String getEmail() {
			return email;
		}
		public void setEmail(String email) {
			this.email = email;
		}
		public String getContact() {
			return contact;
		}
		public void setContact(String contact) {
			this.contact = contact;
		}
		public String getAddress() {
			return address;
		}
		public void setAddress(String address) {
			this.address = address;
		}
		public String getCity() {
			return city;
		}
		public void setCity(String city) {
			this.city = city;
		}
		public String getState() {
			return state;
		}
		public void setState(String state) {
			this.state = state;
		}
		public String getCountry() {
			return country;
		}
		public void setCountry(String country) {
			this.country = country;
		}
		public String getZipCode() {
			return zipCode;
		}
		public void setZipCode(String zipCode) {
			this.zipCode = zipCode;
		}
		public double getTotalAmount() {
			return totalAmount;
		}
		public void setTotalAmount(double totalAmount) {
			this.totalAmount = totalAmount;
		}
		public String getStatus() {
			return status;
		}
		public void setStatus(String status) {
			this.status = status;
		}
		public Date getOrderDate() {
			return orderDate;
		}
		public void setOrderDate(Date orderDate) {
			this.orderDate = orderDate;
		}

		
		}
	    
	    


