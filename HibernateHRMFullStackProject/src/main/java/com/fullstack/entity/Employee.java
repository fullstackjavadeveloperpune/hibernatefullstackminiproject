package com.fullstack.entity;

import java.util.Date;
import java.util.Objects;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;

@Entity
@Table(name = "EMPLOYEE")
public class Employee {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int empId;

	private String empName;

	private String empAddress;

	private double empSalary;

	@Column(unique = true)
	private long empContactNumber;

	private String empDepartment;

	private String empGender;

	@Temporal(TemporalType.DATE)
	private Date empDOB;

	@Column(unique = true)
	private String empEmailId;

	private String empPassword;

	public Employee() {
		// TODO Auto-generated constructor stub
	}

	public Employee(String empName, String empAddress, double empSalary, long empContactNumber, String empDepartment,
			String empGender, Date empDOB, String empEmailId, String empPassword) {
		super();
		this.empName = empName;
		this.empAddress = empAddress;
		this.empSalary = empSalary;
		this.empContactNumber = empContactNumber;
		this.empDepartment = empDepartment;
		this.empGender = empGender;
		this.empDOB = empDOB;
		this.empEmailId = empEmailId;
		this.empPassword = empPassword;
	}

	public int getEmpId() {
		return empId;
	}

	public void setEmpId(int empId) {
		this.empId = empId;
	}

	public String getEmpName() {
		return empName;
	}

	public void setEmpName(String empName) {
		this.empName = empName;
	}

	public String getEmpAddress() {
		return empAddress;
	}

	public void setEmpAddress(String empAddress) {
		this.empAddress = empAddress;
	}

	public double getEmpSalary() {
		return empSalary;
	}

	public void setEmpSalary(double empSalary) {
		this.empSalary = empSalary;
	}

	public long getEmpContactNumber() {
		return empContactNumber;
	}

	public void setEmpContactNumber(long empContactNumber) {
		this.empContactNumber = empContactNumber;
	}

	public String getEmpDepartment() {
		return empDepartment;
	}

	public void setEmpDepartment(String empDepartment) {
		this.empDepartment = empDepartment;
	}

	public String getEmpGender() {
		return empGender;
	}

	public void setEmpGender(String empGender) {
		this.empGender = empGender;
	}

	public Date getEmpDOB() {
		return empDOB;
	}

	public void setEmpDOB(Date empDOB) {
		this.empDOB = empDOB;
	}

	public String getEmpEmailId() {
		return empEmailId;
	}

	public void setEmpEmailId(String empEmailId) {
		this.empEmailId = empEmailId;
	}

	public String getEmpPassword() {
		return empPassword;
	}

	public void setEmpPassword(String empPassword) {
		this.empPassword = empPassword;
	}

	@Override
	public String toString() {
		return "Employee [empId=" + empId + ", empName=" + empName + ", empAddress=" + empAddress + ", empSalary="
				+ empSalary + ", empContactNumber=" + empContactNumber + ", empDepartment=" + empDepartment
				+ ", empGender=" + empGender + ", empDOB=" + empDOB + ", empEmailId=" + empEmailId + ", empPassword="
				+ empPassword + "]";
	}

	@Override
	public int hashCode() {
		return Objects.hash(empAddress, empContactNumber, empDOB, empDepartment, empEmailId, empGender, empId, empName,
				empPassword, empSalary);
	}

	@Override
	public boolean equals(Object obj) {
		if (this == obj)
			return true;
		if (obj == null)
			return false;
		if (getClass() != obj.getClass())
			return false;
		Employee other = (Employee) obj;
		return Objects.equals(empAddress, other.empAddress) && empContactNumber == other.empContactNumber
				&& Objects.equals(empDOB, other.empDOB) && Objects.equals(empDepartment, other.empDepartment)
				&& Objects.equals(empEmailId, other.empEmailId) && Objects.equals(empGender, other.empGender)
				&& empId == other.empId && Objects.equals(empName, other.empName)
				&& Objects.equals(empPassword, other.empPassword)
				&& Double.doubleToLongBits(empSalary) == Double.doubleToLongBits(other.empSalary);
	}

}
