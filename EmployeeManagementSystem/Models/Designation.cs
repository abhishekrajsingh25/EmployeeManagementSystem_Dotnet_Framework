using System;

namespace EmployeeManagementSystem.Models
{
    public class Designation
    {
        public int DesignationId { get; set; }

        public int DepartmentId { get; set; }

        public string DesignationName { get; set; }
    }
}