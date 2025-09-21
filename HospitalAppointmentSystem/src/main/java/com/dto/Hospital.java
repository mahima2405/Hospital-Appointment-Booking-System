package com.dto;

public class Hospital {
	public int id;
	public String full_name;
	public String Gender;
	public int Age;
	public String Email;
	public Long Phone;
	public String Address;
	public String purpose;
	public String Doctor;
	public String Date;
	public String Time;
	public String Note;

	public Hospital() {
	}

	
	
	public Hospital(int id, String full_name, String gender, int age, String email, Long phone, String address,
			String purpose, String doctor, String date, String time, String note) {
		super();
		this.id = id;
		this.full_name = full_name;
		Gender = gender;
		Age = age;
		Email = email;
		Phone = phone;
		Address = address;
		this.purpose = purpose;
		Doctor = doctor;
		Date = date;
		Time = time;
		Note = note;
	}



	public Hospital(String full_name, String gender, int age, String email, Long phone, String address, String purpose,
			String doctor, String date, String time, String note) {
		this.full_name = full_name;
		Gender = gender;
		Age = age;
		Email = email;
		Phone = phone;
		Address = address;
		this.purpose = purpose;
		Doctor = doctor;
		Date = date;
		Time = time;
		Note = note;
	}

	
	public int getId() {
		return id;
	}



	public void setId(int id) {
		this.id = id;
	}



	public String getFull_name() {
		return full_name;
	}

	public void setFull_name(String full_name) {
		this.full_name = full_name;
	}

	public String getGender() {
		return Gender;
	}

	public void setGender(String gender) {
		Gender = gender;
	}

	public int getAge() {
		return Age;
	}

	public void setAge(int age) {
		Age = age;
	}

	public String getEmail() {
		return Email;
	}

	public void setEmail(String email) {
		Email = email;
	}

	public Long getPhone() {
		return Phone;
	}

	public void setPhone(Long phone) {
		Phone = phone;
	}

	public String getAddress() {
		return Address;
	}

	public void setAddress(String address) {
		Address = address;
	}

	public String getPurpose() {
		return purpose;
	}

	public void setPurpose(String purpose) {
		this.purpose = purpose;
	}

	public String getDoctor() {
		return Doctor;
	}

	public void setDoctor(String doctor) {
		Doctor = doctor;
	}

	public String getDate() {
		return Date;
	}

	public void setDate(String date) {
		Date = date;
	}

	public String getTime() {
		return Time;
	}

	public void setTime(String time) {
		Time = time;
	}

	public String getNote() {
		return Note;
	}

	public void setNote(String note) {
		Note = note;
	}

}
