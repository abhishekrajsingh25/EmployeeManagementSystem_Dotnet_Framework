using System;
using System.Linq;
using EmployeeManagementSystem.Data;

namespace EmployeeManagementSystem
{
    public partial class Dashboard : System.Web.UI.Page
    {
        EmployeeManager manager = new EmployeeManager();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            var employees = manager.GetAllEmployees();

            lblTotalEmployees.Text = employees.Count.ToString();

            lblActiveEmployees.Text =
                employees.Count(e => e.IsActive).ToString();

            lblInactiveEmployees.Text =
                employees.Count(e => !e.IsActive).ToString();

            lblDepartments.Text =
                CommonData.Departments.Count.ToString();

        var recentEmployees = employees
        .Where(e => e.DateOfJoining >= DateTime.Today.AddDays(-30))
        .Select(e => new
        {
            e.EmployeeCode,

            EmployeeName = e.FirstName + " " + e.LastName,

            Department = CommonData.Departments
                .FirstOrDefault(d => d.DepartmentId == e.DepartmentId)?
                .DepartmentName,

            DateOfJoining = e.DateOfJoining.ToString("dd MMM yyyy")
        })
        .OrderByDescending(e => e.DateOfJoining)
        .ToList();

            gvRecentEmployees.DataSource = recentEmployees;
            gvRecentEmployees.DataBind();
        }
    }
}