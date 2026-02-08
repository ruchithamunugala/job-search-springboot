package com.job.service;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import com.job.MyUserDetails;
import com.job.jparepository.UserRepository;
import com.job.model.User;

@Service
public class MyUserDetailsService implements UserDetailsService{
	
	@Autowired
	private UserRepository ur;

	@Override
	public UserDetails loadUserByUsername(String userName) throws UsernameNotFoundException {
		Optional<User> u=ur.findByUserName(userName);
		u.orElseThrow(() -> new UsernameNotFoundException("username" + userName + "not fount"));
		return u.map(MyUserDetails::new).get();
	}

}
