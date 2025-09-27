package com.fullstack.controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Comparator;
import java.util.Date;

import com.fullstack.entity.Employee;
import com.fullstack.service.EmployeeServiceImpl;
import com.fullstack.service.IEmployeeService;

/**
 * Servlet implementation class EmployeeController
 */
@WebServlet("/EmployeeController")
public class EmployeeController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public EmployeeController() {
		super();
		// TODO Auto-generated constructor stub
	}

	String SIGNUP_PAGE = "/signup.jsp";

	String SIGNIN_PAGE = "/signin.jsp";

	String EDITDATA_PAGE = "/edit.jsp";

	String SHOWDATA_PAGE = "/show.jsp";

	IEmployeeService employeeService = new EmployeeServiceImpl();

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		// response.getWriter().append("Served at: ").append(request.getContextPath());

		String redirect = "";

		String action = request.getParameter("action");

		String employeeName = request.getParameter("empname");

		if (action.equals("signup") && employeeName != null) {

			String empAddress = request.getParameter("empaddress");

			double empSalary = Double.valueOf(request.getParameter("empsalary"));

			long empContactNumber = Long.valueOf(request.getParameter("empcontactnumber"));

			String empDepartment = "";

			String depts[] = request.getParameterValues("empdepartment");

			for (int i = 0; i < depts.length; i++) {
				empDepartment = empDepartment + depts[i] + " ";
			}

			String empGender = request.getParameter("empgender");

			Date empDOB = null;

			SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");

			try {
				empDOB = dateFormat.parse(request.getParameter("empdob"));
			} catch (ParseException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}

			String empEmailId = request.getParameter("empemailid");

			String empPassword = request.getParameter("emppassword");

			Employee employee = new Employee(employeeName, empAddress, empSalary, empContactNumber, empDepartment,
					empGender, empDOB, empEmailId, empPassword);

			employeeService.signUp(employee);

			redirect = SIGNIN_PAGE;

		} else if (action.equals("signin")) {

			String empEmailId = request.getParameter("empemailid");

			String empPassword = request.getParameter("emppassword");

			if (employeeService.signIn(empEmailId, empPassword)) {

				request.setAttribute("empList", employeeService.findAll());
				redirect = SHOWDATA_PAGE;
			} else {

				request.setAttribute("msg", "Oops Invalid Credentials, Please try again!!!!!");
				redirect = SIGNIN_PAGE;
			}

		} else if (action.equals("edit_form")) {
			redirect = EDITDATA_PAGE;
		} else if (action.equals("edit")) {

			int empId = Integer.parseInt(request.getParameter("empid"));

			String empName = request.getParameter("empname");

			String empAddress = request.getParameter("empaddress");

			double empSalary = Double.valueOf(request.getParameter("empsalary"));

			long empContactNumber = Long.valueOf(request.getParameter("empcontactnumber"));

			String empDepartment = "";

			String depts[] = request.getParameterValues("empdepartment");

			for (int i = 0; i < depts.length; i++) {
				empDepartment = empDepartment + depts[i] + " ";
			}

			String empGender = request.getParameter("empgender");

			Date empDOB = null;

			SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");

			try {
				empDOB = dateFormat.parse(request.getParameter("empdob"));
			} catch (ParseException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}

			String empEmailId = request.getParameter("empemailid");

			String empPassword = request.getParameter("emppassword");

			Employee employee = new Employee(empName, empAddress, empSalary, empContactNumber, empDepartment, empGender,
					empDOB, empEmailId, empPassword);

			employeeService.update(empId, employee);

			request.setAttribute("empList", employeeService.findAll());
			redirect = SHOWDATA_PAGE;

		} else if (action.equals("deletebyid")) {

			int empId = Integer.parseInt(request.getParameter("empid"));

			employeeService.deleteById(empId);

			request.setAttribute("empList", employeeService.findAll());
			redirect = SHOWDATA_PAGE;

		} else if (action.equals("deleteall")) {

			employeeService.deleteAll();

			request.setAttribute("empList", employeeService.findAll());
			redirect = SHOWDATA_PAGE;

		} else if (action.equals("sortbyid")) {

			request.setAttribute("empList",
					employeeService.findAll().stream().sorted(Comparator.comparing(Employee::getEmpId)).toList());

			redirect = SHOWDATA_PAGE;

		} else if (action.equals("sortbyname")) {

			request.setAttribute("empList",
					employeeService.findAll().stream().sorted(Comparator.comparing(Employee::getEmpName)).toList());

			redirect = SHOWDATA_PAGE;

		} else if (action.equals("sortbysalary")) {

			request.setAttribute("empList",
					employeeService.findAll().stream().sorted(Comparator.comparing(Employee::getEmpSalary)).toList());

			redirect = SHOWDATA_PAGE;

		} else if (action.equals("sortbydob")) {

			request.setAttribute("empList",
					employeeService.findAll().stream().sorted(Comparator.comparing(Employee::getEmpDOB)).toList());

			redirect = SHOWDATA_PAGE;

		} else if (action.equals("sortbygender")) {

			request.setAttribute("empList",
					employeeService.findAll().stream().sorted(Comparator.comparing(Employee::getEmpGender)).toList());

			redirect = SHOWDATA_PAGE;

		} else if (action.equals("searchbyname")) {

			String empName = request.getParameter("empname");

			request.setAttribute("empList",
					employeeService.findAll().stream().filter(emp -> emp.getEmpName().equals(empName)).toList());

			redirect = SHOWDATA_PAGE;
		} else if(action.equals("list")) {
			
			request.setAttribute("empList", employeeService.findAll());
			redirect = SHOWDATA_PAGE;
		}

		RequestDispatcher dispatcher = request.getRequestDispatcher(redirect);

		dispatcher.forward(request, response);

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
