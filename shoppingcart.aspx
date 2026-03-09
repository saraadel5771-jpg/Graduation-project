<%@ Page Title="" Language="C#" MasterPageFile="~/customer.Master" AutoEventWireup="true" CodeBehind="shoppingcart.aspx.cs" Inherits="GoldChance.shopping_cart" %><%@ Register src="WUCshoppingcart.ascx" tagname="WUCshoppingcart" tagprefix="uc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <uc1:WUCshoppingcart ID="WUCshoppingcart1" runat="server" />
</asp:Content>
