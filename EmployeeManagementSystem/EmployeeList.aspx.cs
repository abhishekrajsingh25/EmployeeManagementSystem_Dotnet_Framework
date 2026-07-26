using EmployeeManagementSystem.Data;
using EmployeeManagementSystem.Models;
using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace EmployeeManagementSystem
{
    public partial class EmployeeList : System.Web.UI.Page
    {
        EmployeeManager manager = new EmployeeManager();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindDropdowns();
                LoadEmployees();
            }
        }

        private void LoadEmployees()
        {
            gvEmployees.DataSource = GetEmployeeGridData(manager.GetAllEmployees());
            gvEmployees.DataBind();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string searchText = txtSearch.Text.Trim().ToLower();

            var employees = manager.GetAllEmployees();

            // Search
            if (!string.IsNullOrWhiteSpace(searchText))
            {
                employees = employees.Where(emp =>
                    emp.EmployeeCode.ToLower().Contains(searchText) ||
                    emp.FirstName.ToLower().Contains(searchText) ||
                    emp.LastName.ToLower().Contains(searchText) ||
                    emp.Email.ToLower().Contains(searchText)
                ).ToList();
            }

            // Department Filter
            if (ddlDepartment.SelectedIndex > 0)
            {
                string department = ddlDepartment.SelectedItem.Text;

                int deptId = CommonData.Departments
                                .FirstOrDefault(d => d.DepartmentName == department)
                                ?.DepartmentId ?? 0;

                employees = employees
                            .Where(emp => emp.DepartmentId == deptId)
                            .ToList();
            }

            // Employment Type Filter
            if (ddlEmploymentType.SelectedIndex > 0)
            {
                string type = ddlEmploymentType.SelectedItem.Text;

                employees = employees
                            .Where(emp => emp.EmploymentType == type)
                            .ToList();
            }

            // Status Filter
            if (ddlStatus.SelectedIndex > 0)
            {
                bool status = ddlStatus.SelectedValue == "True";

                employees = employees
                            .Where(emp => emp.IsActive == status)
                            .ToList();
            }

            gvEmployees.DataSource = GetEmployeeGridData(employees);
            gvEmployees.DataBind();

            if (employees.Count == 0)
            {
                lblMessage.Text = "No employees found.";
                lblMessage.Visible = true;
            }
            else
            {
                lblMessage.Visible = false;
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";

            ddlDepartment.SelectedIndex = 0;
            ddlEmploymentType.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;

            lblMessage.Visible = false;

            LoadEmployees();
        }

        protected void btnDeleteConfirmed_Click(object sender, EventArgs e)
        {
            int employeeId = Convert.ToInt32(hfDeleteEmployeeId.Value);

            manager.DeleteEmployee(employeeId);

            LoadEmployees();
        }

        private void BindDropdowns()
        {
            ddlDepartment.Items.Clear();

            ddlDepartment.Items.Add("All");

            foreach (var dept in CommonData.Departments)
            {
                ddlDepartment.Items.Add(dept.DepartmentName);
            }

            ddlEmploymentType.Items.Clear();

            ddlEmploymentType.Items.Add("All");

            foreach (var type in CommonData.EmploymentTypes)
            {
                ddlEmploymentType.Items.Add(type);
            }
        }

        private object GetEmployeeGridData(System.Collections.Generic.List<Employee> employees)
        {
            return employees.Select(emp => new
            {
                emp.EmployeeId,
                emp.EmployeeCode,

                EmployeeName = emp.FirstName + " " + emp.LastName,

                Department = CommonData.Departments
                    .FirstOrDefault(d => d.DepartmentId == emp.DepartmentId)?.DepartmentName,

                Designation = CommonData.Designations
                    .FirstOrDefault(d => d.DesignationId == emp.DesignationId)?.DesignationName,

                emp.Email,
                emp.Mobile,

                DateOfJoining = emp.DateOfJoining.ToString("dd/MM/yyyy"),

                emp.EmploymentType,

                Status = emp.IsActive ? "Active" : "Inactive"
            }).ToList();
        }

        protected void gvEmployees_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int employeeId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ViewEmployee")
            {
                Response.Redirect("EmployeeDetails.aspx?id=" + employeeId);
            }
            else if (e.CommandName == "EditEmployee")
            {
                Response.Redirect("EditEmployee.aspx?id=" + employeeId);
            }
        }
    }
}