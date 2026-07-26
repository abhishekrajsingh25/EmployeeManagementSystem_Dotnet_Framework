using System.Collections.Generic;
using EmployeeManagementSystem.Models;

namespace EmployeeManagementSystem
{
    public static class CommonData
    {
        // States
        public static List<State> States = new List<State>
        {
            new State { StateId = 1, StateName = "Odisha" },
            new State { StateId = 2, StateName = "Maharashtra" },
            new State { StateId = 3, StateName = "Bihar" }
        };

        // Cities
        public static List<City> Cities = new List<City>
        {
            new City { CityId = 1, StateId = 1, CityName = "Bhubaneswar" },
            new City { CityId = 2, StateId = 1, CityName = "Puri" },
            new City { CityId = 3, StateId = 1, CityName = "Cuttuck" },

            new City { CityId = 4, StateId = 2, CityName = "Mumbai" },
            new City { CityId = 5, StateId = 2, CityName = "Pune" },
            new City { CityId = 6, StateId = 2, CityName = "Nagpur" },

            new City { CityId = 7, StateId = 3, CityName = "Patna" },
            new City { CityId = 8, StateId = 3, CityName = "Patna Saheb" },
        };

        // Departments
        public static List<Department> Departments = new List<Department>
        {
            new Department { DepartmentId = 1, DepartmentName = "IT" },
            new Department { DepartmentId = 2, DepartmentName = "HR" },
            new Department { DepartmentId = 3, DepartmentName = "Finance" }
        };

        // Designations
        public static List<Designation> Designations = new List<Designation>
        {
            new Designation { DesignationId = 1, DepartmentId = 1, DesignationName = "Software Developer" },
            new Designation { DesignationId = 2, DepartmentId = 1, DesignationName = "Senior Developer" },
            new Designation { DesignationId = 3, DepartmentId = 1, DesignationName = "Team Lead" },

            new Designation { DesignationId = 4, DepartmentId = 2, DesignationName = "HR Executive" },
            new Designation { DesignationId = 5, DepartmentId = 2, DesignationName = "HR Manager" },

            new Designation { DesignationId = 6, DepartmentId = 3, DesignationName = "Accountant" },
            new Designation { DesignationId = 7, DepartmentId = 3, DesignationName = "Finance Manager" }
        };

        // Employment Types
        public static List<string> EmploymentTypes = new List<string>
        {
            "Permanent",
            "Contract",
            "Intern"
        };
    }
}