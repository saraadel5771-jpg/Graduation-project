<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="projectsView.aspx.cs" Inherits="GoldChance.CategoryView" %>
<%@ Register src="WUCprojectsview.ascx" tagname="WUCprojectsview" tagprefix="uc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <uc1:WUCprojectsview ID="WUCprojectsview1" runat="server" />
</asp:Content>
