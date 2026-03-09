<%@ Page Title="" Language="C#" MasterPageFile="~/anonymous.Master" AutoEventWireup="true" CodeBehind="signup.aspx.cs" Inherits="GoldChance.signup" %>
<%@ Register src="WUCsignup.ascx" tagname="WUCsignup" tagprefix="uc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <uc1:WUCsignup ID="WUCsignup1" runat="server" />
</asp:Content>
