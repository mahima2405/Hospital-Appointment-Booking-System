package com.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.LinkedList;
import java.util.List;

import com.dto.Hospital;



public class HospitalModel {

	public static final String Driver = "com.mysql.cj.jdbc.Driver";
	public static final String URL = "jdbc:mysql://localhost:3306/";
	public static final String DB_name = "Hospital";
	public static final String USERNAME = "root";
	public static final String Password = "root";

	public Connection makeConnection() {
		Connection con = null;
		try {
			Class.forName(Driver);
			con = DriverManager.getConnection(URL + DB_name, USERNAME, Password);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return con;
	}

	public int insertRecord(Hospital h) {
		int i = 0;
		Connection con = null;
		try {
			
			con = makeConnection();
			PreparedStatement ps = con.prepareStatement(
					"Insert into Appointments(full_name,Gender,Age,Email,Phone,Address, Purpose,Doctor,Appointment_date,Time_slot,Additional) values(?,?,?,?,?,?,?,?,?,?,?)");

			ps.setString(1, h.getFull_name());
			ps.setString(2, h.getGender());
			ps.setInt(3, h.getAge());
			ps.setString(4, h.getEmail());
			ps.setLong(5, h.getPhone());
			ps.setString(6, h.getAddress());
			ps.setString(7, h.getPurpose());
			ps.setString(8, h.getDoctor());
			ps.setString(9, h.getDate());
			ps.setString(10, h.getTime());
			ps.setString(11, h.getNote());
			i = ps.executeUpdate();
			
			System.out.println("Rows inserted: " + i);

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		return i;

	}

	public ArrayList<Hospital> showData() {
		ArrayList<Hospital> list = new ArrayList<Hospital>();
		Connection con = null;
		try {
			con = makeConnection();
			PreparedStatement ps = con.prepareStatement("Select * from Appointments");
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Hospital hm = new Hospital(rs.getInt("id"), rs.getString("full_name"), rs.getString("Gender"),
						rs.getInt("Age"), rs.getString("Email"), rs.getLong("Phone"), rs.getString("Address"),
						rs.getString("Purpose"), rs.getString("Doctor"), rs.getString("Appointment_date"),
						rs.getString("Time_slot"), rs.getString("Additional"));
				list.add(hm);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;

	}

	public boolean deletePatient(int id) {
		boolean isDeleted = false;

		try {
			Connection con = makeConnection();

			PreparedStatement ps = con.prepareStatement("delete from Appointments where id=?");
			ps.setInt(1, id);

			int rows = ps.executeUpdate();
			isDeleted = (rows > 0);

		} catch (Exception e) {
			e.printStackTrace();
		}
		return isDeleted;
	}
	
	
	public Hospital getAPatient(int id) {
		Hospital h=null;
		Connection con= null;
		try {
			con=makeConnection();
			PreparedStatement ps= con.prepareStatement("select * from Appointments where id=?");
			ps.setInt(1, id);
			ResultSet rs= ps.executeQuery();
			
			if(rs.next()) {
				h= new Hospital(rs.getString("full_name"), rs.getString("Gender"),
						rs.getInt("Age"), rs.getString("Email"), rs.getLong("Phone"), rs.getString("Address"),
						rs.getString("Purpose"), rs.getString("Doctor"), rs.getString("Appointment_date"),
						rs.getString("Time_slot"), rs.getString("Additional"));
				h.setId(rs.getInt("id"));
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return h;
		
	}
	
	public int update(Hospital h) {
		int i=0;
		try {
			Connection con= makeConnection();
			
			PreparedStatement ps= con.prepareStatement("UPDATE Appointments SET full_name=?, gender=?,Age=?,Email=?,Phone=?,Address=?, Purpose=?,Doctor=?,Appointment_date=?,Time_slot=?,Additional=? where id=?");
			ps.setString(1, h.getFull_name());
			ps.setString(2, h.getGender());
			ps.setInt(3, h.getAge());
			ps.setString(4, h.getEmail());
			ps.setLong(5, h.getPhone());
			ps.setString(6, h.getAddress());
			ps.setString(7, h.getPurpose());
			ps.setString(8, h.getDoctor());
			ps.setString(9, h.getDate());
			ps.setString(10, h.getTime());
			ps.setString(11, h.getNote());
			ps.setInt(12, h.getId());
			
			i= ps.executeUpdate();
		}catch(Exception e) {
			e.printStackTrace();
		}
		return i; 
		
	}

}