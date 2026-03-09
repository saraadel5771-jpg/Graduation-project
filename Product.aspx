<%@ Page Title="" Language="C#" MasterPageFile="~/admin.Master" AutoEventWireup="true" CodeBehind="Product.aspx.cs" Inherits="GoldChance.Product1" %>
<%@ Register src="WUCproduct.ascx" tagname="WUCproduct" tagprefix="uc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <uc1:WUCproduct ID="WUCproduct1" runat="server" />
</asp:Content>
