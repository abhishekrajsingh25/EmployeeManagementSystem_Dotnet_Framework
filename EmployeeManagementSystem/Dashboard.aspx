<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="EmployeeManagementSystem.Dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <h2 class="mb-4">Dashboard</h2>

    <div class="row">

        <div class="col-md-3">
            <div class="card text-bg-primary mb-3">
                <div class="card-body">
                    <h5>Total Employees</h5>
                    <asp:Label ID="lblTotalEmployees" runat="server"
                        CssClass="fs-2 fw-bold"></asp:Label>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-bg-success mb-3">
                <div class="card-body">
                    <h5>Active Employees</h5>
                    <asp:Label ID="lblActiveEmployees" runat="server"
                        CssClass="fs-2 fw-bold"></asp:Label>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-bg-danger mb-3">
                <div class="card-body">
                    <h5>Inactive Employees</h5>
                    <asp:Label ID="lblInactiveEmployees" runat="server"
                        CssClass="fs-2 fw-bold"></asp:Label>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-bg-warning mb-3">
                <div class="card-body">
                    <h5>Departments</h5>
                    <asp:Label ID="lblDepartments" runat="server"
                        CssClass="fs-2 fw-bold"></asp:Label>
                </div>
            </div>
        </div>

    </div>

    <div class="row mt-3">

    <!-- Recent Employees -->

    <div class="col-md-8">

        <div class="card shadow-sm">

            <div class="card-header bg-white">
                <strong>Joined in Last 30 Days</strong>
            </div>

            <div class="card-body">

                <asp:GridView
                    ID="gvRecentEmployees"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-bordered table-hover">

                    <Columns>

                        <asp:BoundField
                            DataField="EmployeeCode"
                            HeaderText="Employee Code" />

                        <asp:BoundField
                            DataField="EmployeeName"
                            HeaderText="Employee Name" />

                        <asp:BoundField
                            DataField="Department"
                            HeaderText="Department" />

                        <asp:BoundField
                            DataField="DateOfJoining"
                            HeaderText="Date Of Joining" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

    <!-- Quick Links -->

    <div class="col-md-4">

        <div class="card shadow-sm">

            <div class="card-header bg-white">
                <strong>Quick Links</strong>
            </div>

            <div class="card-body">

                <asp:Button
                    ID="btnAddEmployee"
                    runat="server"
                    Text="+ Add New Employee"
                    CssClass="btn btn-success w-100 mb-3"
                    PostBackUrl="~/AddEmployee.aspx" />

                <asp:Button
                    ID="btnViewEmployees"
                    runat="server"
                    Text="View All Employees"
                    CssClass="btn btn-primary w-100"
                    PostBackUrl="~/EmployeeList.aspx" />

            </div>

        </div>

    </div>

</div>

</asp:Content>