using System;
using System.Linq;
using System.Web.UI;
using EmployeeManagementSystem.Data;
using EmployeeManagementSystem.Models;

namespace EmployeeManagementSystem
{
    public partial class EmployeeDetails : Page
    {
        private EmployeeManager manager = new EmployeeManager();
        private int employeeId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!int.TryParse(Request.QueryString["id"], out employeeId))
            {
                Response.Redirect("EmployeeList.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadEmployee();
            }
        }

        private void LoadEmployee()
        {
            Employee employee = manager.GetEmployeeById(employeeId);

            if (employee == null)
            {
                Response.Redirect("EmployeeList.aspx");
                return;
            }

            // Photo
            if (!string.IsNullOrWhiteSpace(employee.PhotoPath))
                imgPhoto.ImageUrl = employee.PhotoPath;
            else
                imgPhoto.ImageUrl = "~/employee-images/default.png";

            // Basic Details
            lblEmployeeCode.Text = employee.EmployeeCode;
            lblStatus.Text = employee.IsActive ? "Active" : "Inactive";

            if (employee.IsActive)
                lblStatus.CssClass = "badge bg-success fs-6 px-3 py-2";
            else
                lblStatus.CssClass = "badge bg-danger fs-6 px-3 py-2";

            lblName.Text = employee.FirstName + " " + employee.LastName;
            lblDOB.Text = employee.DateOfBirth.ToString("dd MMM yyyy");
            lblGender.Text = employee.Gender;
            lblEmail.Text = employee.Email;
            lblMobile.Text = employee.Mobile;
            lblAddress.Text = employee.Address;

            // State
            lblState.Text = CommonData.States
                .FirstOrDefault(s => s.StateId == employee.StateId)?
                .StateName ?? "";

            // City
            lblCity.Text = CommonData.Cities
                .FirstOrDefault(c => c.CityId == employee.CityId)?
                .CityName ?? "";

            // Department
            lblDepartment.Text = CommonData.Departments
                .FirstOrDefault(d => d.DepartmentId == employee.DepartmentId)?
                .DepartmentName ?? "";

            // Designation
            lblDesignation.Text = CommonData.Designations
                .FirstOrDefault(d => d.DesignationId == employee.DesignationId)?
                .DesignationName ?? "";

            lblJoiningDate.Text = employee.DateOfJoining.ToString("dd MMM yyyy");
            lblEmploymentType.Text = employee.EmploymentType;
            lblSalary.Text = "₹" + employee.Salary.ToString("N0");
            lblEmployeeStatus.Text = employee.IsActive ? "Active" : "Inactive";
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            Response.Redirect("EditEmployee.aspx?id=" + employeeId);
        }
    }
}