package com.codeIT.in.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.codeIT.in.model.MailInfo;
import com.codeIT.in.model.Student;
import com.codeIT.in.service.StudentService;

@Controller
public class HomeController {

	   @Autowired
	   private StudentService service;
	   
	   @Autowired
	   private JavaMailSender sender;
	   
	
	 public HomeController() {
		 System.out.println("HomeController :: Object Created");
	 }
	
	@RequestMapping("/")
	public String landingPage() {
		System.out.println("landingPage :: called......");
		return "index";
	}
	@RequestMapping("/log")
	public String loginPage() {
	   System.out.println("loginPage :: Called...");	
	 	return "login"; // WEB-INF/jsp/login.jsp
	}
	@RequestMapping("/contactPage")
	public String contactPage() {
	   System.out.println("contactPage :: Called...");	
	 	return "contact"; // WEB-INF/jsp/login.jsp
	}
	
	@RequestMapping("/login")
	//@ResponseBody
	public String loginCheck( @RequestParam("uname") String username ,
			                     @RequestParam("pass") String password,
			                      ModelMap map) {
		System.out.println(username+ "   "+password);
		 
		   List<Student> list = service.getAllRecords(username, password);
		    
		      if(list!=null) {
		    	  
		    	  map.addAttribute("data",list);
		    	  return "success";
		      }
		      else {
		    	  return "index";
		      }
	}
	@RequestMapping("/regPage")
	public String regPage() {
		
		return "register";
	}
	
	@RequestMapping("/reg")
	public String insertStudent(@ModelAttribute Student stu) {

	
		  if(stu.getRollno()!=0) {
			  System.out.println(stu);
				 service.saveStudent(stu);
				 	  
		  }
		  
		return "index";
	}
	
	// this method will accept email information and sends confirmation
	@RequestMapping("/send")
	public String  sendEmail(@ModelAttribute MailInfo info) {
		System.out.println(info.getName()+"  "+info.getMail()+"  "+info.getQuery()+"   "+info.getMobileNo());
		
		// logic to send email 
		
		SimpleMailMessage mailMessage = new SimpleMailMessage();
		mailMessage.setFrom("hiteshwankhede11@gmail.com");
		mailMessage.setTo(info.getMail());
		mailMessage.setSubject(info.getQuery());
		mailMessage.setText("Hi "+info.getName()+"  \nThank you reaching us will back as soon as possible");

		sender.send(mailMessage);
		
		return "contact";
	}
	@RequestMapping("/delete")
	public String deleteData(@RequestParam int rollno , ModelMap map) {
	List<Student> stuList =	service.deleteStudent(rollno);
	  map.addAttribute("data",stuList);
	  return "success";
	}
   	
	@RequestMapping("/edit")
	public String editData(@RequestParam int rollno , ModelMap map) {
		  Student stu =  service.editStudent(rollno);
		   map.addAttribute("data" ,stu);
		  return "update";
	}
}









