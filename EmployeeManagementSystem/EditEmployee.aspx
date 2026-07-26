<%@ Page Title="Edit Employee" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="EditEmployee.aspx.cs"
    Inherits="EmployeeManagementSystem.EditEmployee" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container mt-4">

        <div class="row mb-3">
            <div class="col">
                <h2>Edit Employee</h2>
            </div>
        </div>

        <div class="row">

            <!-- LEFT MENU -->
            <div class="col-md-3">

                <div class="list-group">

                    <asp:LinkButton
                        ID="lnkPersonal"
                        runat="server"
                        CssClass="list-group-item list-group-item-action active"
                        OnClick="lnkPersonal_Click">
                    Personal Information
                    </asp:LinkButton>

                    <asp:LinkButton
                        ID="lnkContact"
                        runat="server"
                        CssClass="list-group-item list-group-item-action"
                        OnClick="lnkContact_Click">
                    Contact Information
                    </asp:LinkButton>

                    <asp:LinkButton
                        ID="lnkEmployment"
                        runat="server"
                        CssClass="list-group-item list-group-item-action"
                        OnClick="lnkEmployment_Click">
                    Employment Information
                    </asp:LinkButton>

                </div>

            </div>

            <!-- RIGHT PANEL -->

            <div class="col-md-9">

                <asp:MultiView
                    ID="mvEmployee"
                    runat="server"
                    ActiveViewIndex="0">

                    <!-- PERSONAL -->

                    <asp:View ID="vwPersonal" runat="server">

                        <div class="card">

                            <div class="card-header bg-primary text-white">
                                <strong>Personal Information</strong>
                            </div>

                            <div class="card-body">

                                <div class="row">

                                    <div class="col-md-4 mb-3">

                                        <label class="form-label">Employee Code</label>

                                        <asp:TextBox
                                            ID="txtEmployeeCode"
                                            runat="server"
                                            CssClass="form-control" />

                                        <small id="errEmployeeCode" class="text-danger"></small>

                                    </div>

                                    <div class="col-md-4 mb-3">

                                        <label class="form-label">First Name</label>

                                        <asp:TextBox
                                            ID="txtFirstName"
                                            runat="server"
                                            CssClass="form-control" />

                                        <small id="errFirstName" class="text-danger"></small>

                                    </div>

                                    <div class="col-md-4 mb-3">

                                        <label class="form-label">Last Name</label>

                                        <asp:TextBox
                                            ID="txtLastName"
                                            runat="server"
                                            CssClass="form-control" />

                                        <small id="errLastName" class="text-danger"></small>

                                    </div>

                                </div>

                                <div class="row">

                                    <div class="col-md-4 mb-3">

                                        <label class="form-label">Date Of Birth</label>

                                        <asp:TextBox
                                            ID="txtDOB"
                                            runat="server"
                                            TextMode="Date"
                                            CssClass="form-control" />

                                        <small id="errDOB" class="text-danger"></small>

                                    </div>

                                    <div class="col-md-4 mb-3">

                                        <label class="form-label">Gender</label>

                                        <asp:DropDownList
                                            ID="ddlGender"
                                            runat="server"
                                            CssClass="form-select">

                                            <asp:ListItem Value="">
                                            -- Select Gender --
                                            </asp:ListItem>

                                            <asp:ListItem>Male</asp:ListItem>
                                            <asp:ListItem>Female</asp:ListItem>
                                            <asp:ListItem>Other</asp:ListItem>

                                        </asp:DropDownList>

                                        <small id="errGender" class="text-danger"></small>

                                    </div>

                                    <div class="col-md-4 mb-3">

                                        <label class="form-label">Profile Photo</label>

                                        <asp:FileUpload
                                            ID="fuPhoto"
                                            runat="server"
                                            CssClass="form-control" />

                                        <small id="errPhoto" class="text-danger"></small>

                                    </div>

                                </div>

                            </div>

                            <div class="card-footer text-end">

                                <asp:Button
                                    ID="btnNextPersonal"
                                    runat="server"
                                    Text="Next"
                                    CssClass="btn btn-primary"
                                    OnClientClick="return validatePersonal();"
                                    OnClick="btnNextPersonal_Click" />

                            </div>

                        </div>

                    </asp:View>


                    <!-- CONTACT -->

                    <asp:View ID="vwContact" runat="server">

                        <div class="card">

                            <div class="card-header bg-primary text-white">
                                <strong>Contact Information</strong>
                            </div>

                            <div class="card-body">

                                <div class="row">

                                    <div class="col-md-6 mb-3">

                                        <label class="form-label">Email</label>

                                        <asp:TextBox
                                            ID="txtEmail"
                                            runat="server"
                                            CssClass="form-control" />

                                        <small id="errEmail" class="text-danger"></small>

                                    </div>

                                    <div class="col-md-6 mb-3">

                                        <label class="form-label">Mobile</label>

                                        <asp:TextBox
                                            ID="txtMobile"
                                            runat="server"
                                            CssClass="form-control" />

                                        <small id="errMobile" class="text-danger"></small>

                                    </div>

                                </div>

                                <div class="mb-3">

                                    <label class="form-label">Address</label>

                                    <asp:TextBox
                                        ID="txtAddress"
                                        runat="server"
                                        TextMode="MultiLine"
                                        Rows="3"
                                        CssClass="form-control" />

                                    <small id="errAddress" class="text-danger"></small>

                                </div>

                                <div class="row">

                                    <div class="col-md-6 mb-3">

                                        <label class="form-label">State</label>

                                        <asp:DropDownList
                                            ID="ddlState"
                                            runat="server"
                                            CssClass="form-select"
                                            AutoPostBack="true"
                                            OnSelectedIndexChanged="ddlState_SelectedIndexChanged">
                                        </asp:DropDownList>

                                        <small id="errState" class="text-danger"></small>

                                    </div>

                                    <div class="col-md-6 mb-3">

                                        <label class="form-label">City</label>

                                        <asp:DropDownList
                                            ID="ddlCity"
                                            runat="server"
                                            CssClass="form-select">
                                        </asp:DropDownList>

                                        <small id="errCity" class="text-danger"></small>

                                    </div>

                                </div>

                            </div>

                            <div class="card-footer">

                                <asp:Button
                                    ID="btnPreviousContact"
                                    runat="server"
                                    Text="Previous"
                                    CssClass="btn btn-secondary"
                                    OnClick="btnPreviousContact_Click" />

                                <asp:Button
                                    ID="btnNextContact"
                                    runat="server"
                                    Text="Next"
                                    CssClass="btn btn-primary float-end"
                                    OnClientClick="return validateContact();"
                                    OnClick="btnNextContact_Click" />

                            </div>

                        </div>

                    </asp:View>

                    <!-- EMPLOYMENT -->

                    <asp:View ID="vwEmployment" runat="server">

                        <div class="card">

                            <div class="card-header bg-primary text-white">
                                <strong>Employment Information</strong>
                            </div>

                            <div class="card-body">

                                <div class="row">

                                    <div class="col-md-6 mb-3">

                                        <label class="form-label">Department</label>

                                        <asp:DropDownList
                                            ID="ddlDepartment"
                                            runat="server"
                                            CssClass="form-select"
                                            AutoPostBack="true"
                                            OnSelectedIndexChanged="ddlDepartment_SelectedIndexChanged">
                                        </asp:DropDownList>

                                        <small id="errDepartment" class="text-danger"></small>

                                    </div>

                                    <div class="col-md-6 mb-3">

                                        <label class="form-label">Designation</label>

                                        <asp:DropDownList
                                            ID="ddlDesignation"
                                            runat="server"
                                            CssClass="form-select">
                                        </asp:DropDownList>

                                        <small id="errDesignation" class="text-danger"></small>

                                    </div>

                                </div>

                                <div class="row">

                                    <div class="col-md-4 mb-3">

                                        <label class="form-label">
                                            Date Of Joining
                                        </label>

                                        <asp:TextBox
                                            ID="txtJoiningDate"
                                            runat="server"
                                            TextMode="Date"
                                            CssClass="form-control" />

                                        <small id="errJoiningDate" class="text-danger"></small>

                                    </div>

                                    <div class="col-md-4 mb-3">

                                        <label class="form-label">
                                            Employment Type
                                        </label>

                                        <asp:DropDownList
                                            ID="ddlEmploymentType"
                                            runat="server"
                                            CssClass="form-select">
                                        </asp:DropDownList>

                                        <small id="errEmploymentType" class="text-danger"></small>

                                    </div>

                                    <div class="col-md-4 mb-3">

                                        <label class="form-label">
                                            Salary
                                        </label>

                                        <asp:TextBox
                                            ID="txtSalary"
                                            runat="server"
                                            CssClass="form-control" />

                                        <small id="errSalary" class="text-danger"></small>

                                    </div>

                                </div>

                                <div class="row">

                                    <div class="col-md-4">

                                        <label class="form-label">
                                            Status
                                        </label>

                                        <<asp:DropDownList
                                            ID="ddlStatus"
                                            runat="server"
                                            CssClass="form-select">

                                            <asp:ListItem Text="Active" Value="Active" Selected="True" />
                                            <asp:ListItem Text="Inactive" Value="Inactive" />

                                        </asp:DropDownList>

                                    </div>

                                </div>

                            </div>

                            <div class="card-footer">

                                <asp:Button
                                    ID="btnPreviousEmployment"
                                    runat="server"
                                    Text="Previous"
                                    CssClass="btn btn-secondary"
                                    OnClick="btnPreviousEmployment_Click" />

                                <asp:Button
                                    ID="btnSave"
                                    runat="server"
                                    Text="Update Employee"
                                    CssClass="btn btn-success float-end"
                                    OnClientClick="return validateEmployment();"
                                    OnClick="btnSave_Click" />

                            </div>

                        </div>

                    </asp:View>

                </asp:MultiView>

            </div>

        </div>

    </div>
    <script>

        function showError(controlId, errorId, message) {

            const control = document.getElementById(controlId);
            const error = document.getElementById(errorId);

            control.classList.add("is-invalid");
            error.innerHTML = message;
        }

        function clearError(controlId, errorId) {

            const control = document.getElementById(controlId);
            const error = document.getElementById(errorId);

            control.classList.remove("is-invalid");
            error.innerHTML = "";
        }

        function validateRequired(controlId, errorId, message) {

            clearError(controlId, errorId);

            let value = document.getElementById(controlId).value.trim();

            if (value == "") {

                showError(controlId, errorId, message);
                return false;
            }

            return true;
        }

        function validateDropdown(controlId, errorId, message) {

            clearError(controlId, errorId);

            let value = document.getElementById(controlId).value;

            if (value == "") {

                showError(controlId, errorId, message);
                return false;
            }

            return true;
        }

        function validateEmail(controlId, errorId) {

            clearError(controlId, errorId);

            let email = document.getElementById(controlId).value.trim();

            if (email == "") {

                showError(controlId, errorId, "Email is required.");
                return false;
            }

            let pattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (!pattern.test(email)) {

                showError(controlId, errorId, "Enter a valid email.");
                return false;
            }

            return true;
        }

        function validateMobile(controlId, errorId) {

            clearError(controlId, errorId);

            let mobile = document.getElementById(controlId).value.trim();

            if (!/^\d{10}$/.test(mobile)) {

                showError(controlId, errorId,
                    "Enter a valid 10 digit mobile number.");

                return false;
            }

            return true;
        }

        function validateSalary(controlId, errorId) {

            clearError(controlId, errorId);

            let salary = document.getElementById(controlId).value.trim();

            if (salary == "") {

                showError(controlId, errorId,
                    "Salary is required.");

                return false;
            }

            if (isNaN(salary)) {

                showError(controlId, errorId,
                    "Salary must be numeric.");

                return false;
            }

            if (parseFloat(salary) < 10000) {

                showError(controlId, errorId,
                    "Salary should be at least ₹10,000.");

                return false;
            }

            return true;
        }

        function validatePersonal() {

            let valid = true;

            valid = validateRequired("<%= txtEmployeeCode.ClientID %>",
                "errEmployeeCode",
                "Employee Code is required.") && valid;

            valid = validateRequired("<%= txtFirstName.ClientID %>",
                "errFirstName",
                "First Name is required.") && valid;

            valid = validateRequired("<%= txtLastName.ClientID %>",
                "errLastName",
                "Last Name is required.") && valid;

            valid = validateRequired("<%= txtDOB.ClientID %>",
                "errDOB",
                "Date of Birth is required.") && valid;

            valid = validateDropdown("<%= ddlGender.ClientID %>",
                "errGender",
                "Select Gender.") && valid;

            return valid;
        }

        function validateContact() {

            let valid = true;

            valid = validateEmail("<%= txtEmail.ClientID %>",
                "errEmail") && valid;

            valid = validateMobile("<%= txtMobile.ClientID %>",
                "errMobile") && valid;

            valid = validateRequired("<%= txtAddress.ClientID %>",
                "errAddress",
                "Address is required.") && valid;

            valid = validateDropdown("<%= ddlState.ClientID %>",
                "errState",
                "Select State.") && valid;

            valid = validateDropdown("<%= ddlCity.ClientID %>",
                "errCity",
                "Select City.") && valid;

            return valid;
        }

        function validateEmployment() {

            let valid = true;

            valid = validateDropdown("<%= ddlDepartment.ClientID %>",
                "errDepartment",
                "Select Department.") && valid;

            valid = validateDropdown("<%= ddlDesignation.ClientID %>",
                "errDesignation",
                "Select Designation.") && valid;

            valid = validateRequired("<%= txtJoiningDate.ClientID %>",
                "errJoiningDate",
                "Joining Date is required.") && valid;

            valid = validateDropdown("<%= ddlEmploymentType.ClientID %>",
                "errEmploymentType",
                "Select Employment Type.") && valid;

            valid = validateSalary("<%= txtSalary.ClientID %>",
                "errSalary") && valid;

            return valid;
        }

    </script>
</asp:Content>
