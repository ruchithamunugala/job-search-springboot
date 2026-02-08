package com.job.jparepository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.job.model.JobDetails;

public interface JobJpaRepository extends JpaRepository<JobDetails,Integer> {

}
