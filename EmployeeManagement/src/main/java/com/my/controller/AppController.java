package com.my.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.my.model.Admin;
import com.my.model.Employee;
import com.my.service.IAdminService;
import com.my.service.IEmployeeService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AppController {
	
	
	    @Autowired
	    private  IAdminService admService;
	    
	    @Autowired
	    private  IEmployeeService empService;
	 
	    // home page  open  
	    @GetMapping(value = {"/" ,"/home"})
	    public String home()
	    {
	    	return "Dashboard";
	    }
	    
	    
	    // login  page  open  
	    @GetMapping("/login")
	    public String showLoginPage()
	    {
	    	return "login";
	    }
	    
	    
	    // registration  page open  
	    @GetMapping("register")
	    public String  showRegistrationPage()
	    {
	    	return "registration";
	    }
	    
	    
	    // Add  Employee Page  load 
	    @GetMapping("/addEmployee")
	    public  String  addEmployeepage()
	    {
	    	return  "addEmployee";
	    }
	    
	    // getting all employee List  
	    @GetMapping("/employeeList")
	    public  String  showEmpList(HttpSession session,  RedirectAttributes redirect)
	    {
	    	List<Employee> allEmployee = empService.getAllEmployee();
	    	if(allEmployee != null)
	    	{
	    		session.setAttribute("employeeList", allEmployee);
	    		return  "viewEmployee";
	    	}
	    	else
	    	{
	    		redirect.addFlashAttribute("msg", "No Employee  Found...");
	    		return "viewEmployee";
	    	}
	    	
	    }
	    
	    // admin register  process  
	    @PostMapping("/adminRegister")
	    public String adminRegister(@ModelAttribute("adm") Admin adm ,RedirectAttributes redirect)
	    { 
	    	String saveAdmin = admService.saveAdmin(adm);	
	    	if(saveAdmin != null)
	    	{
	    		redirect.addFlashAttribute("msg", saveAdmin);
	    	}
	    	return "redirect:login";
	    }
	    
	    
	    // admin  login  process 
	    @PostMapping("/admlogin")
	    public String  adminLogin(@RequestParam String email,@RequestParam String password,HttpSession session,Model model,RedirectAttributes redirect)
	    {
	    	 Admin adm = admService.adminLogin(email);

	         if (adm != null && adm.getPassword().equals(password)) {
	             // Set session attribute
	             session.setAttribute("loggedInUser", adm);
	             return "redirect:home"; // redirect to list page after login
	         } else {
	             redirect.addFlashAttribute("msg", "Invalid  username or password");
	             return "redirect:login"; // return to login page with error message
	         }
	    }
	    
	     
	    //  Employee save  process  
	    @PostMapping("/empSave")
	    public String employeeSave(@ModelAttribute("emp") Employee emp ,RedirectAttributes redirect)
	    {
	    	String msg = empService.saveEmployee(emp);
	    	redirect.addFlashAttribute("successMsg", msg);
	    	return "redirect:/";
	    }
	    
	    @GetMapping("/edit/{id}")
	    public String showEditForm(@PathVariable("id") Integer id, Model model) {
	        Employee employee = empService.getEmployeeById(id);
	        if (employee == null) {
	            model.addAttribute("errorMsg", "Employee not found!");
	            return "redirect:/employee/list";
	        }
	        model.addAttribute("employee", employee);
	        return "updateEmployee";
	    }
	    
	    
	    @PostMapping("/update")
	    public String updateEmployee(@ModelAttribute("employee") Employee employee,
	                                 RedirectAttributes redirectAttributes) {
	        boolean updated = empService.updateEmployee(employee);
	        if (updated) {
	            redirectAttributes.addFlashAttribute("msg", "Employee updated successfully!");
	        } else {
	            redirectAttributes.addFlashAttribute("msg", "Failed to update employee!");
	        }
	        return "redirect:employeeList";
	    }
	     
	    @GetMapping("/delete/{id}")
	    public  String  deleteEmployee(@PathVariable("id") Integer id ,RedirectAttributes redirectAttributes)
	    {  
	    	boolean deleteEmployee = empService.deleteEmployee(id);
	    	if(deleteEmployee)
	    	{
	    		redirectAttributes.addFlashAttribute("msg", "Employee Delete  Successfully ... ");
	    	}
	    	else {
	    		redirectAttributes.addFlashAttribute("msg", "Employee  not  Deleted");
			}
	    	return  "redirect:/employeeList";
	    }
	    
	    // logout  admin  
	    @GetMapping("/logout")
	    public String logout(HttpSession session,RedirectAttributes redirect) {
	        session.invalidate();
	        redirect.addFlashAttribute("successMsg", "Logout Successfully...");
	        
	        return "redirect:/";
	    }

}
