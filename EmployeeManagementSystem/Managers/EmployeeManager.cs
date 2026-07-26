using System.Collections.Generic;
using System.Linq;
using EmployeeManagementSystem.Models;

namespace EmployeeManagementSystem.Data
{
    public class EmployeeManager
    {
        public List<Employee> GetAllEmployees()
        {
            return EmployeeStorage.Employees;
        }

        public Employee GetEmployeeById(int id)
        {
            return EmployeeStorage.Employees
                .FirstOrDefault(e => e.EmployeeId == id);
        }

        public void AddEmployee(Employee employee)
        {
            employee.EmployeeId = EmployeeStorage.Employees.Count + 1;
            EmployeeStorage.Employees.Add(employee);
        }

        public void UpdateEmployee(Employee employee)
        {
            Employee existing = GetEmployeeById(employee.EmployeeId);

            if (existing != null)
            {
                existing.EmployeeCode = employee.EmployeeCode;
                existing.FirstName = employee.FirstName;
                existing.LastName = employee.LastName;
                existing.Email = employee.Email;
                existing.Mobile = employee.Mobile;
                existing.Address = employee.Address;
                existing.StateId = employee.StateId;
                existing.CityId = employee.CityId;
                existing.DepartmentId = employee.DepartmentId;
                existing.DesignationId = employee.DesignationId;
                existing.DateOfBirth = employee.DateOfBirth;
                existing.DateOfJoining = employee.DateOfJoining;
                existing.EmploymentType = employee.EmploymentType;
                existing.Salary = employee.Salary;
                existing.Gender = employee.Gender;
                existing.IsActive = employee.IsActive;
                existing.PhotoPath = employee.PhotoPath;
            }
        }

        public void DeleteEmployee(int id)
        {
            Employee employee = GetEmployeeById(id);

            if (employee != null)
            {
                EmployeeStorage.Employees.Remove(employee);
            }
        }
    }
}