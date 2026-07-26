<%@ Page Title="Employee Details"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="EmployeeDetails.aspx.cs"
    Inherits="EmployeeManagementSystem.EmployeeDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<div class="container mt-4">

    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3>Employee Details</h3>

        <asp:Button
            ID="btnTopBack"
            runat="server"
            Text="← Back to List"
            CssClass="btn btn-primary"
            PostBackUrl="~/EmployeeList.aspx" />
    </div>

    <div class="card shadow-sm">

        <div class="card-body">

            <div class="row">

                <!-- LEFT -->

                <div class="col-md-3 border-end text-center">

                    <asp:Image
                        ID="imgPhoto"
                        runat="server"
                        CssClass="img-thumbnail mb-3"
                        Width="180"
                        Height="200" />

                    <h4>
                        <asp:Label ID="lblEmployeeCode" runat="server" />
                    </h4>

                    <asp:Label
                        ID="lblStatus"
                        runat="server"
                        CssClass="badge bg-success fs-6 px-3 py-2" />

                </div>

                <!-- CENTER -->

                <div class="col-md-4 border-end">

                    <table class="table table-borderless">

                        <tr>
                            <th>Full Name</th>
                            <td><asp:Label ID="lblName" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>Date of Birth</th>
                            <td><asp:Label ID="lblDOB" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>Gender</th>
                            <td><asp:Label ID="lblGender" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>Email</th>
                            <td><asp:Label ID="lblEmail" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>Mobile</th>
                            <td><asp:Label ID="lblMobile" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>Address</th>
                            <td><asp:Label ID="lblAddress" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>State</th>
                            <td><asp:Label ID="lblState" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>City</th>
                            <td><asp:Label ID="lblCity" runat="server" /></td>
                        </tr>

                    </table>

                </div>

                <!-- RIGHT -->

                <div class="col-md-5">

                    <table class="table table-borderless">

                        <tr>
                            <th>Department</th>
                            <td><asp:Label ID="lblDepartment" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>Designation</th>
                            <td><asp:Label ID="lblDesignation" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>Date of Joining</th>
                            <td><asp:Label ID="lblJoiningDate" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>Employment Type</th>
                            <td><asp:Label ID="lblEmploymentType" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>Monthly Salary</th>
                            <td><asp:Label ID="lblSalary" runat="server" /></td>
                        </tr>

                        <tr>
                            <th>Employee Status</th>
                            <td><asp:Label ID="lblEmployeeStatus" runat="server" /></td>
                        </tr>

                    </table>

                </div>

            </div>

        </div>

        <div class="card-footer text-end">

            <asp:Button
                ID="btnEdit"
                runat="server"
                Text="Edit Employee"
                CssClass="btn btn-warning"
                OnClick="btnEdit_Click" />

            <asp:Button
                ID="btnBack"
                runat="server"
                Text="Back to List"
                CssClass="btn btn-secondary ms-2"
                PostBackUrl="~/EmployeeList.aspx" />

        </div>

    </div>

</div>

</asp:Content>