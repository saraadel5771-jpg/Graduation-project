<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="Projects.aspx.cs" Inherits="GoldChance.Project" %>
<%@ Register src="WUCprojects.ascx" tagname="WUCprojects" tagprefix="uc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <uc1:WUCprojects ID="WUCprojects1" runat="server" />
</asp:Content>
