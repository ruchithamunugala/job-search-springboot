package com.job.controller;

import java.util.List;
import java.util.Optional;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.ModelAndView;

import com.job.jparepository.UserRepository;
import com.job.model.User;
import com.job.model.JobDetails;
import com.job.service.JobService;

@RestController
public class LoginController {
	
	@Autowired
	private JobService jobService;

	@Autowired
	private PasswordEncoder passwordEncoder;
	@Autowired
	private UserRepository ur;
	@Autowired

	@GetMapping("/login")
	public ModelAndView login() {
		ModelAndView m=new ModelAndView();
		m.setViewName("login");
		return m; 
	}
	
	@GetMapping("/logout-success")
	public ModelAndView logout() {
		ModelAndView m=new ModelAndView();
		m.addObject("message","You have successfully logged out");
		m.setViewName("login");
		return m; 
	}
	
	@RequestMapping("/default")
	public ModelAndView defaultAfterLogin(HttpServletRequest request)
	{
		ModelAndView m = new ModelAndView();
		List<JobDetails> jobs = jobService.selectAllJobData();
		m.addObject("jobs",jobs);
		if(request.isUserInRole("ROLE_ADMIN")) 
		{
			m.setViewName("getjobsadmin");
		}
		else
		{
			m.setViewName("getjobspage");
		}
		return m;
		
	}
	
	
	@GetMapping("/admin/createnewuser/page")
	public ModelAndView toCreateUserPage() {
		ModelAndView m=new ModelAndView();
		m.addObject("message", "Must login as admin");
		m.setViewName("createnewuser");
		return m; 
	}
	
	@PostMapping("/admin/createnewuser/1")
	public ModelAndView createNewUser1(User user) {
		ModelAndView m=new ModelAndView();
		if(user != null) {
			Optional<User> exist=ur.findByUserName(user.getUserName());
			if(exist.isEmpty()) {
				user.setPassword(passwordEncoder.encode(user.getPassword()));
				ur.save(user);
				m.addObject("message", "User " + user.getUserName() + " successfully created, please login");
				m.setViewName("login");		
			}
			else {
				m.addObject("error", "username already exists, please use other userame");	
				m.setViewName("createnewuser");
			}
		}else {
			m.addObject("error", "Somethink went wrong, please try again");
			m.setViewName("createnewuser");
		}
		return m;
	}


	
}
