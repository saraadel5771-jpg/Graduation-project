<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="productview.aspx.cs" Inherits="GoldChance.productview" %>
<%@ Register src="WUCproductview.ascx" tagname="WUCproductview" tagprefix="uc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <uc1:WUCproductview ID="WUCproductview1" runat="server" />
</asp:Content>
