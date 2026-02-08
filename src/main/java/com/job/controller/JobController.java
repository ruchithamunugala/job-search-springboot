package com.job.controller;

import java.util.Arrays;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.servlet.ModelAndView;

import com.job.model.JobDetails;
import com.job.model.JobDetails1;
import com.job.service.JobService;

@RestController
public class JobController {
	
	@Autowired
	private JobService jobService;
	
	@Autowired
	private RestTemplate restTemplate;
	
	@RequestMapping()
	public String sayHello() {
		return "Hello";
	}
//	@RequestMapping("/restapi")
//	public List<JobDetails1> getJobData()
//	{
//		String url="http://localhost:8081/jobs";
//		JobDetails1[] jobdata=restTemplate.getForObject(url,JobDetails1[].class);
//		return Arrays.asList(jobdata);
//		
//	}
	
	@RequestMapping("/admin/addjobs")
	public ModelAndView getEmployeespage(){
		
		ModelAndView m = new ModelAndView();
		m.setViewName("createjob");
		return m;
		
	}
	
	@RequestMapping("/edit/{id}")
	public ModelAndView editJob(@PathVariable int id){
		
		ModelAndView m = new ModelAndView();
		JobDetails existingjobs = jobService.selectJobData(id);
		m.addObject("jobs",existingjobs);
		m.setViewName("editJob");
		return m;
		
	}
	
	@RequestMapping(value="/editsave",method=RequestMethod.POST)
	public ModelAndView editsave(@ModelAttribute("jobs") JobDetails job) 
	{
		jobService.insertJobData(job);
		return new ModelAndView("redirect:/admin/jobs");
	}
	
	@RequestMapping(value="/delete/{id}",method=RequestMethod.GET)
	public ModelAndView delete(@PathVariable int id)
	{
		jobService.deleteJobData(id);
		return new ModelAndView("redirect:/admin/jobs");
	}
	
	@RequestMapping("/jobs")
	public ModelAndView selectAllJobData()
	{
		ModelAndView m = new ModelAndView();
		List<JobDetails> jobs = jobService.selectAllJobData();
		m.addObject("jobs",jobs);
		m.setViewName("getjobspage");
		return m;
		
	}
	@RequestMapping("/admin/jobs")
	public ModelAndView selectAllJobData1()
	{
		ModelAndView m = new ModelAndView();
		List<JobDetails> jobs = jobService.selectAllJobData();
		m.addObject("jobs",jobs);
		m.setViewName("getjobsadmin");
		return m;
		
	}
	@RequestMapping(value="/addsave",method=RequestMethod.POST)
	public ModelAndView addsave(@ModelAttribute("jobs") JobDetails job) 
	{
		jobService.insertJobData(job);
		return new ModelAndView("redirect:/admin/jobs");
	}
	
	
//	@RequestMapping("/jobs")
//	public List<JobDetails> selectAllJobData(){
//		
//		List<JobDetails> jobs = jobService.selectAllJobData();
//		return jobs;
//	}
	
	@GetMapping(value="/jobs/{id}")
	public JobDetails selectJobData(@PathVariable int id) {
		
		return jobService.selectJobData(id);
	}
	
	@PostMapping(value="/jobs")
	public ModelAndView insertJobData(JobDetails job) {
		
		jobService.insertJobData(job);
		ModelAndView m=new ModelAndView();
		List<JobDetails> jobs=jobService.selectAllJobData();
		m.addObject("jobs",jobs);
		m.setViewName("getjobspage");
		return m;
	}
	
	@PutMapping(value="/edit/{id}")
	public void updateJobData(@PathVariable int id,@RequestBody JobDetails job) {
		jobService.updateJobData(id, job);
	}
	
	@DeleteMapping(value="/delete/{id}")
	public void deleteJobData(@PathVariable int id) {
		jobService.deleteJobData(id);
	}

}
