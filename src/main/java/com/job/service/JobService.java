package com.job.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.job.jparepository.JobJpaRepository;
import com.job.model.JobDetails;

@Service
public class JobService {
	
	@Autowired
	private JobJpaRepository jobJpaRepository;
	
	public List<JobDetails> selectAllJobData(){
		
		return jobJpaRepository.findAll();
		
	}
		
	public JobDetails selectJobData(int id) {
		
		return jobJpaRepository.findById(id).orElse(null);
	}
	
	public void insertJobData(JobDetails job) {
		
		jobJpaRepository.save(job);
		
	}
	
	public void updateJobData(int id,JobDetails job) {
		
		jobJpaRepository.save(job);
	}
	
	public void deleteJobData(int id) {
		jobJpaRepository.deleteById(id);
	}

}
