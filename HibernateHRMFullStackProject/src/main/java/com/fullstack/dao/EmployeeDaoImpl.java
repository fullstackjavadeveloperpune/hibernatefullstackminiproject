package com.fullstack.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.cfg.Configuration;

import com.fullstack.entity.Employee;

public class EmployeeDaoImpl implements IEmployeeDao {

	private SessionFactory factory = new Configuration().configure().buildSessionFactory();

	@Override
	public void signUp(Employee employee) {
		// TODO Auto-generated method stub

		Session session = factory.openSession();

		Transaction transaction = session.beginTransaction();

		session.save(employee);

		transaction.commit();

	}

	@Override
	public boolean signIn(String empEmailId, String empPassword) {
		// TODO Auto-generated method stub

		boolean flag = false;

		for (Employee employee : findAll()) {
			if (employee.getEmpEmailId().equals(empEmailId) && employee.getEmpPassword().equals(empPassword)) {
				flag = true;
				break;
			}
		}
		return flag;
	}

	@Override
	public Employee findById(int empId) {
		// TODO Auto-generated method stub

		Session session = factory.openSession();

		return session.get(Employee.class, empId);
	}

	@Override
	public List<Employee> findAll() {
		// TODO Auto-generated method stub

		Session session = factory.openSession();

		return session.createQuery("from Employee").list();
	}

	@Override
	public void update(int empId, Employee employee) {
		// TODO Auto-generated method stub

		Session session = factory.openSession();

		Transaction transaction = session.beginTransaction();

		Employee employee1 = findById(empId);

		employee1.setEmpName(employee.getEmpName());
		employee1.setEmpAddress(employee.getEmpAddress());
		employee1.setEmpSalary(employee.getEmpSalary());
		employee1.setEmpContactNumber(employee.getEmpContactNumber());
		employee1.setEmpDepartment(employee.getEmpDepartment());
		employee1.setEmpGender(employee.getEmpGender());
		employee1.setEmpDOB(employee.getEmpDOB());
		employee1.setEmpEmailId(employee.getEmpEmailId());
		employee1.setEmpPassword(employee.getEmpPassword());

		session.update(employee1);
		transaction.commit();

	}

	@Override
	public void deleteById(int empId) {
		// TODO Auto-generated method stub
		Session session = factory.openSession();

		Transaction transaction = session.beginTransaction();

		Employee employee = findById(empId);

		session.delete(employee);

		transaction.commit();
	}

	@Override
	public void deleteAll() {
		// TODO Auto-generated method stub
		Session session = factory.openSession();

		Transaction transaction = session.beginTransaction();

		session.createQuery("delete from Employee").executeUpdate();

		transaction.commit();
	}

}
