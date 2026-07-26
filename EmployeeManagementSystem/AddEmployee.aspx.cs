using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using EmployeeManagementSystem.Models;
using EmployeeManagementSystem.Data;

namespace EmployeeManagementSystem
{
    public partial class AddEmployee : Page
    {
        private EmployeeManager manager = new EmployeeManager();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindStates();
                BindDepartments();
                BindEmploymentTypes();

                ddlCity.Items.Add(new ListItem("-- Select City --", ""));
                ddlDesignation.Items.Add(new ListItem("-- Select Designation --", ""));

                SetActiveStep(0);
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Final server-side business validation

            if (manager.GetAllEmployees().Any(ex =>
                ex.EmployeeCode.Equals(txtEmployeeCode.Text.Trim(),
                StringComparison.OrdinalIgnoreCase)))
            {
                SetActiveStep(0);

                ClientScript.RegisterStartupScript(
                    GetType(),
                    "empcode",
                    "document.getElementById('errEmployeeCode').innerHTML='Employee Code already exists.';",
                    true);

                return;
            }

            if (manager.GetAllEmployees().Any(ex =>
                ex.Email.Equals(txtEmail.Text.Trim(),
                StringComparison.OrdinalIgnoreCase)))
            {
                SetActiveStep(1);

                ClientScript.RegisterStartupScript(
                    GetType(),
                    "email",
                    "document.getElementById('errEmail').innerHTML='Email already exists.';",
                    true);

                return;
            }

            DateTime dob = Convert.ToDateTime(txtDOB.Text);

            int age = DateTime.Today.Year - dob.Year;

            if (dob > DateTime.Today.AddYears(-age))
                age--;

            if (age < 18)
            {
                SetActiveStep(0);

                ClientScript.RegisterStartupScript(
                    GetType(),
                    "age",
                    "document.getElementById('errDOB').innerHTML='Employee must be at least 18 years old.';",
                    true);

                return;
            }

            string photoPath = "";

            if (fuPhoto.HasFile)
            {
                string extension = System.IO.Path.GetExtension(fuPhoto.FileName).ToLower();

                if (extension != ".jpg" &&
                    extension != ".jpeg" &&
                    extension != ".png")
                {
                    SetActiveStep(0);

                    ClientScript.RegisterStartupScript(
                        GetType(),
                        "photo",
                        "document.getElementById('errPhoto').innerHTML='Only JPG, JPEG and PNG files are allowed.';",
                        true);

                    return;
                }

                if (fuPhoto.PostedFile.ContentLength > 2 * 1024 * 1024)
                {
                    SetActiveStep(0);

                    ClientScript.RegisterStartupScript(
                        GetType(),
                        "photo2",
                        "document.getElementById('errPhoto').innerHTML='Maximum image size is 2 MB.';",
                        true);

                    return;
                }

                string fileName = Guid.NewGuid() + extension;

                string folder = Server.MapPath("~/employee-images/");

                if (!System.IO.Directory.Exists(folder))
                {
                    System.IO.Directory.CreateDirectory(folder);
                }

                fuPhoto.SaveAs(System.IO.Path.Combine(folder, fileName));

                photoPath = "~/employee-images/" + fileName;
            }

            Employee employee = new Employee
            {
                EmployeeCode = txtEmployeeCode.Text.Trim(),
                FirstName = txtFirstName.Text.Trim(),
                LastName = txtLastName.Text.Trim(),
                DateOfBirth = Convert.ToDateTime(txtDOB.Text),
                Gender = ddlGender.SelectedValue,
                Email = txtEmail.Text.Trim(),
                Mobile = txtMobile.Text.Trim(),
                Address = txtAddress.Text.Trim(),
                StateId = Convert.ToInt32(ddlState.SelectedValue),
                CityId = Convert.ToInt32(ddlCity.SelectedValue),
                DepartmentId = Convert.ToInt32(ddlDepartment.SelectedValue),
                DesignationId = Convert.ToInt32(ddlDesignation.SelectedValue),
                DateOfJoining = Convert.ToDateTime(txtJoiningDate.Text),
                EmploymentType = ddlEmploymentType.SelectedValue,
                Salary = Convert.ToDecimal(txtSalary.Text),
                IsActive = ddlStatus.SelectedValue == "Active",
                PhotoPath = photoPath
            };

            manager.AddEmployee(employee);

            Response.Redirect("EmployeeList.aspx");
        }


        private void SetActiveStep(int index)
        {
            mvEmployee.ActiveViewIndex = index;

            lnkPersonal.CssClass =
                "list-group-item list-group-item-action";

            lnkContact.CssClass =
                "list-group-item list-group-item-action";

            lnkEmployment.CssClass =
                "list-group-item list-group-item-action";

            switch (index)
            {
                case 0:
                    lnkPersonal.CssClass += " active";
                    break;

                case 1:
                    lnkContact.CssClass += " active";
                    break;

                case 2:
                    lnkEmployment.CssClass += " active";
                    break;
            }
        }

        protected void btnNextPersonal_Click(object sender, EventArgs e)
        {
            SetActiveStep(1);
        }

        protected void btnPreviousContact_Click(object sender, EventArgs e)
        {
            SetActiveStep(0);
        }

        protected void btnNextContact_Click(object sender, EventArgs e)
        {
            SetActiveStep(2);
        }

        protected void btnPreviousEmployment_Click(object sender, EventArgs e)
        {
            SetActiveStep(1);
        }

        protected void lnkPersonal_Click(object sender, EventArgs e)
        {
            SetActiveStep(0);
        }

        protected void lnkContact_Click(object sender, EventArgs e)
        {
            SetActiveStep(1);
        }

        protected void lnkEmployment_Click(object sender, EventArgs e)
        {
            SetActiveStep(2);
        }

        private void BindStates()
        {
            ddlState.Items.Clear();

            ddlState.Items.Add(new ListItem("-- Select State --", ""));

            foreach (var state in CommonData.States)
            {
                ddlState.Items.Add(
                    new ListItem(
                        state.StateName,
                        state.StateId.ToString()));
            }
        }

        private void BindDepartments()
        {
            ddlDepartment.Items.Clear();

            ddlDepartment.Items.Add(new ListItem("-- Select Department --", ""));

            foreach (var department in CommonData.Departments)
            {
                ddlDepartment.Items.Add(
                    new ListItem(
                        department.DepartmentName,
                        department.DepartmentId.ToString()));
            }
        }

        private void BindEmploymentTypes()
        {
            ddlEmploymentType.Items.Clear();

            ddlEmploymentType.Items.Add(new ListItem("-- Select Type --", ""));

            foreach (string type in CommonData.EmploymentTypes)
            {
                ddlEmploymentType.Items.Add(
                    new ListItem(type, type));
            }
        }

        protected void ddlState_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlCity.Items.Clear();

            ddlCity.Items.Add(new ListItem("-- Select City --", ""));

            if (string.IsNullOrEmpty(ddlState.SelectedValue))
                return;

            int stateId = Convert.ToInt32(ddlState.SelectedValue);

            var cities = CommonData.Cities
                            .Where(c => c.StateId == stateId)
                            .ToList();

            foreach (var city in cities)
            {
                ddlCity.Items.Add(
                    new ListItem(
                        city.CityName,
                        city.CityId.ToString()));
            }

            SetActiveStep(1);
        }

        protected void ddlDepartment_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlDesignation.Items.Clear();

            ddlDesignation.Items.Add(
                new ListItem("-- Select Designation --", ""));

            if (string.IsNullOrEmpty(ddlDepartment.SelectedValue))
                return;

            int departmentId = Convert.ToInt32(ddlDepartment.SelectedValue);

            var designations = CommonData.Designations
                                   .Where(d => d.DepartmentId == departmentId)
                                   .ToList();

            foreach (var designation in designations)
            {
                ddlDesignation.Items.Add(
                    new ListItem(
                        designation.DesignationName,
                        designation.DesignationId.ToString()));
            }

            SetActiveStep(2);
        }

    }
}