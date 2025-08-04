
package com.skp.configuration;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityCustomizer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.security.web.csrf.CookieCsrfTokenRepository;
import org.springframework.security.web.csrf.XorCsrfTokenRequestAttributeHandler;

import com.skp.filter.AppFilter;
import com.skp.service.IServiceMgmt;

@Configuration
@EnableWebSecurity
public class SecurityConfig {

	@Autowired
	private IServiceMgmt service;
	
	
	@Autowired private AppFilter jwtfilter;

	@Bean
	public BCryptPasswordEncoder pwdEncoder() {

		return new BCryptPasswordEncoder();
	}

//	@SneakyThrows
//	@Bean
//	public SecurityFilterChain security(HttpSecurity http) {
//		
//		http.authorizeHttpRequests((req)
//				->req.requestMatchers("/login","/register").permitAll()
//				.anyRequest().authenticated()).httpBasic(Customizer.withDefaults())
//		.formLogin(Customizer.withDefaults());
//		return http.build();
//	}	

	
	
	@Bean
	public DaoAuthenticationProvider authProvider() {
		DaoAuthenticationProvider authprovider = new DaoAuthenticationProvider();

		authprovider.setPasswordEncoder(pwdEncoder());
		authprovider.setUserDetailsService(service);
		return authprovider;
	}

	
	
	
	@Bean
	public AuthenticationManager authenticationManager(AuthenticationConfiguration config) throws Exception {
		return config.getAuthenticationManager();
	}

	
	
	
	
	@Bean
	public SecurityFilterChain security(HttpSecurity http) throws Exception {
	    System.err.println("SecurityConfig.security()");
	    http
	        .authorizeHttpRequests(auth -> auth
	            .requestMatchers(
	                "/home**",
	                "/error",
	                "/login", 
	                "/varifyUser",
	                "/favicon.ico",
	                "/WEB-INF/pages/**",
	                "/signup",
	                "/register",
	                "/swagger-ui/**",
	                "/v3/api-docs/**",
	                "/resources/**",
	                "/static/**"
	            ).permitAll()
	            .anyRequest().authenticated()
	        )
	        .sessionManagement(session -> session
	            .sessionCreationPolicy(SessionCreationPolicy.IF_REQUIRED)
	        )
	        .addFilterBefore(jwtfilter, UsernamePasswordAuthenticationFilter.class)
	        .csrf(csrf -> csrf.disable()); // Completely disable CSRF protection
	    return http.build();
	}
	
	
	    @Bean
	    public WebSecurityCustomizer webSecurityCustomizer() {
	        return (web) -> web.ignoring().requestMatchers(
	            "/resources/**",
	            "/static/**",
	            "/css/**",
	            "/js/**",
	            "/images/**",
	            "/webjars/**"
	        );
	    }
	
}
