<%@ Page Title="Employee List" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="EmployeeList.aspx.cs"
    Inherits="EmployeeManagementSystem.EmployeeList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container mt-4">

        <h2 class="mb-4">Employee List</h2>

        <div class="card mb-4">
            <div class="card-body">

                <div class="row">

                    <div class="col-md-3">
                        <label>Search</label>

                        <asp:TextBox
                            ID="txtSearch"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Code, Name or Email">
                        </asp:TextBox>
                    </div>

                    <div class="col-md-3">
                        <label>Department</label>

                        <asp:DropDownList
                            ID="ddlDepartment"
                            runat="server"
                            CssClass="form-select">
                        </asp:DropDownList>
                    </div>

                    <div class="col-md-2">
                        <label>Employment Type</label>

                        <asp:DropDownList
                            ID="ddlEmploymentType"
                            runat="server"
                            CssClass="form-select">
                        </asp:DropDownList>
                    </div>

                    <div class="col-md-2">
                        <label>Status</label>

                        <asp:DropDownList
                            ID="ddlStatus"
                            runat="server"
                            CssClass="form-select">

                            <asp:ListItem Text="All" Value=""></asp:ListItem>
                            <asp:ListItem Text="Active" Value="True"></asp:ListItem>
                            <asp:ListItem Text="Inactive" Value="False"></asp:ListItem>

                        </asp:DropDownList>
                    </div>

                    <div class="col-md-2 d-flex align-items-end">

                        <asp:Button
                            ID="btnSearch"
                            runat="server"
                            Text="Search"
                            CssClass="btn btn-primary me-2"
                            OnClick="btnSearch_Click" />

                        <asp:Button
                            ID="btnReset"
                            runat="server"
                            Text="Reset"
                            CssClass="btn btn-secondary"
                            OnClick="btnReset_Click" />

                    </div>

                </div>

            </div>
        </div>

        <asp:Label ID="lblMessage"
            runat="server"
            CssClass="alert alert-warning d-block"
            Visible="false">
        </asp:Label>

        <asp:HiddenField
            ID="hfDeleteEmployeeId"
            runat="server" />

        <asp:Button
            ID="btnDeleteConfirmed"
            runat="server"
            Style="display: none;"
            OnClick="btnDeleteConfirmed_Click" />

        <asp:GridView
            ID="gvEmployees"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="table table-bordered table-hover align-middle"
            GridLines="None"
            DataKeyNames="EmployeeId"
            OnRowCommand="gvEmployees_RowCommand">

            <Columns>

                <asp:BoundField DataField="EmployeeCode" HeaderText="Employee Code" />

                <asp:BoundField DataField="EmployeeName" HeaderText="Employee Name" />

                <asp:BoundField DataField="Department" HeaderText="Department" />

                <asp:BoundField DataField="Designation" HeaderText="Designation" />

                <asp:BoundField DataField="Email" HeaderText="Email" />

                <asp:BoundField DataField="Mobile" HeaderText="Mobile" />

                <asp:BoundField DataField="DateOfJoining" HeaderText="Date of Joining" />

                <asp:BoundField DataField="EmploymentType" HeaderText="Employment Type" />

                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>

                        <span class='badge <%# Eval("Status").ToString()=="Active" ? "bg-success" : "bg-danger" %>'>
                            <%# Eval("Status") %>
                        </span>

                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">

                    <ItemTemplate>

                        <asp:LinkButton
                            ID="btnView"
                            runat="server"
                            CommandName="ViewEmployee"
                            CommandArgument='<%# Eval("EmployeeId") %>'
                            CssClass="btn btn-sm btn-info me-1"
                            ToolTip="View">

                            <i class="bi bi-eye-fill"></i>

                        </asp:LinkButton>

                        <asp:LinkButton
                            ID="btnEdit"
                            runat="server"
                            CommandName="EditEmployee"
                            CommandArgument='<%# Eval("EmployeeId") %>'
                            CssClass="btn btn-sm btn-warning me-1"
                            ToolTip="Edit">

                            <i class="bi bi-pencil-square"></i>

                        </asp:LinkButton>

                        <asp:LinkButton
                            ID="btnDelete"
                            runat="server"
                            CssClass="btn btn-danger btn-sm"
                            ToolTip="Delete"
                            OnClientClick='<%# "return confirmDelete(" + Eval("EmployeeId") + ");" %>'>

                            <i class="bi bi-trash-fill"></i>

                        </asp:LinkButton>

                    </ItemTemplate>

                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

<script>

    function confirmDelete(employeeId) {

        Swal.fire({
            title: 'Delete Employee?',
            text: 'This action cannot be undone.',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#dc3545',
            cancelButtonColor: '#6c757d',
            confirmButtonText: 'Yes, Delete',
            cancelButtonText: 'Cancel'
        }).then((result) => {

            if (result.isConfirmed) {

                document.getElementById('<%= hfDeleteEmployeeId.ClientID %>').value = employeeId;

                document.getElementById('<%= btnDeleteConfirmed.ClientID %>').click();


            }

        });

        return false;
    }

</script>

</asp:Content>
