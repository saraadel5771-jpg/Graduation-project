<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="productdetails.aspx.cs" Inherits="GoldChance.productdetails" %>
<%@ Register src="WUCproductdetails.ascx" tagname="WUCproductdetails" tagprefix="uc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <uc1:WUCproductdetails ID="WUCproductdetails1" runat="server" />
</asp:Content>
