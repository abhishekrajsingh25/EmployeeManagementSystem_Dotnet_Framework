using System;
using System.Collections.Generic;
using EmployeeManagementSystem.Models;

namespace EmployeeManagementSystem
{
    public static class EmployeeStorage
    {
        public static List<Employee> Employees = new List<Employee>
        {
            new Employee
            {
                EmployeeId = 1,
                EmployeeCode = "EMP001",
                FirstName = "Rahul",
                LastName = "Sharma",
                DateOfBirth = new DateTime(1998,5,10),
                Gender = "Male",
                Email = "rahul@example.com",
                Mobile = "9876543210",
                Address = "Mumbai",
                StateId = 1,
                CityId = 1,
                DepartmentId = 1,
                DesignationId = 1,
                DateOfJoining = new DateTime(2024,1,15),
                EmploymentType = "Permanent",
                Salary = 45000,
                IsActive = true,
                PhotoPath = "employee-images/default.png"
            },

            new Employee
            {
                EmployeeId = 2,
                EmployeeCode = "EMP002",
                FirstName = "Priya",
                LastName = "Patel",
                DateOfBirth = new DateTime(1997,9,18),
                Gender = "Female",
                Email = "priya@example.com",
                Mobile = "9123456789",
                Address = "Ahmedabad",
                StateId = 2,
                CityId = 4,
                DepartmentId = 2,
                DesignationId = 4,
                DateOfJoining = new DateTime(2023,8,10),
                EmploymentType = "Permanent",
                Salary = 40000,
                IsActive = true,
                PhotoPath = "employee-images/default.png"
            }
        };
    }
}