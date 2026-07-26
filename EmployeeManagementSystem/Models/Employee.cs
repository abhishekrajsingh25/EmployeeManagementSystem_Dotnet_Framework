using System;

namespace EmployeeManagementSystem.Models
{
    public class Employee
    {
        public int EmployeeId { get; set; }

        public string EmployeeCode { get; set; }

        public string FirstName { get; set; }

        public string LastName { get; set; }

        public DateTime DateOfBirth { get; set; }

        public string Gender { get; set; }

        public string Email { get; set; }

        public string Mobile { get; set; }

        public string Address { get; set; }

        public int StateId { get; set; }

        public int CityId { get; set; }

        public int DepartmentId { get; set; }

        public int DesignationId { get; set; }

        public DateTime DateOfJoining { get; set; }

        public string EmploymentType { get; set; }

        public decimal Salary { get; set; }

        public bool IsActive { get; set; }

        public string PhotoPath { get; set; }
    }
}