package com.job.model;

import javax.persistence.Entity;
import javax.persistence.Id;

public class JobDetails1 {
	
	private int id;
	private String title;
	private String location;
	
	public JobDetails1() {
		super();
	}
	
	public JobDetails1(int id, String title, String location) {
		super();
		this.id = id;
		this.title = title;
		this.location = location;
	}

	public JobDetails1(String title, String location) {
		super();
		this.title = title;
		this.location = location;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}
}
	
