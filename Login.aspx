<%@ Page Title="" Language="C#" MasterPageFile="~/anonymous.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="GoldChance.Login" %>
<%@ Register src="WUClogin.ascx" tagname="WUClogin" tagprefix="uc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <uc1:WUClogin ID="WUClogin1" runat="server" />
</asp:Content>
