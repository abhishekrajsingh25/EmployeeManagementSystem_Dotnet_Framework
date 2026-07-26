<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Home.aspx.cs"
    Inherits="EmployeeManagementSystem.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="text-center mt-5">

        <h1>Employee Management System</h1>

        <p class="lead">
            Welcome to the Employee Management System.
        </p>

        <a href="Dashboard.aspx" class="btn btn-primary">
            Go to Dashboard
        </a>

    </div>

</asp:Content>