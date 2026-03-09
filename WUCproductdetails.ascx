<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="WUCproductdetails.ascx.cs" Inherits="GoldChance.WUCproductdetails" %>
<style type="text/css">
    .auto-style1 {
        width: 109%;
        height: 334px;
    }
    .auto-style2 {
        width: 334px;
    }
    .auto-style3 {
        margin-top: 0px;
    }
    .auto-style4 {
        width: 354px;
    }
    .auto-style5 {
        text-decoration: underline;
    }
    .auto-style6 {
        text-align: right;
        width: 370px;
    }
    .auto-style7 {
        width: 370px;
    }
    .auto-style8 {
        color: #FFFFFF;
    }
</style>
<table class="auto-style1">
    <tr>
        <td class="auto-style6" rowspan="7">
            <asp:Image ID="imgproduct" runat="server" Height="208px" Width="278px" />
        </td>
        <td colspan="3">
            <asp:Label ID="Label1" runat="server" CssClass="auto-style5" Font-Bold="True" Font-Names="Tahoma" Font-Size="X-Large" ForeColor="Gold" Text="Product Details"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style2">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Text="Product Name :"></asp:Label>
        </td>
        <td class="auto-style4">
            <asp:Label ID="lblproductname" runat="server" Font-Bold="True"></asp:Label>
        </td>
        <td rowspan="6">
            <asp:Image ID="Image2" runat="server" Height="150px" ImageUrl="~/pngtree-shopping-cart-icon-design-image_2286202.jpg" Width="213px" />
        </td>
    </tr>
    <tr>
        <td class="auto-style2">
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Text="Price:"></asp:Label>
        </td>
        <td class="auto-style4">
            <asp:Label ID="lblprice" runat="server" Font-Bold="True"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style2">
            <asp:Label ID="Label4" runat="server" Font-Bold="True" Text="Size:"></asp:Label>
        </td>
        <td class="auto-style4">
            <asp:Label ID="lblsize" runat="server" Font-Bold="True"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style2">
            <asp:Label ID="Label5" runat="server" Font-Bold="True" Text="Quantity:"></asp:Label>
        </td>
        <td class="auto-style4">
            <asp:Label ID="lblquantity" runat="server" Font-Bold="True"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style2">
            <asp:Label ID="Label6" runat="server" Font-Bold="True" Text="Description:"></asp:Label>
        </td>
        <td class="auto-style4">
            <asp:Label ID="lbldescription" runat="server" Font-Bold="True"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style2">
            <asp:Label ID="Label7" runat="server" Font-Bold="True" Text="Quantity You Want:"></asp:Label>
        </td>
        <td class="auto-style4">
            <asp:TextBox ID="txtquantity" runat="server" CssClass="auto-style3" Font-Bold="True" Height="22px" Width="52px">1</asp:TextBox>
&nbsp;<asp:ImageButton ID="btnshopping" runat="server" Height="38px" ImageUrl="~/pngtree-shopping-cart-icon-design-image_2286202.jpg" OnClick="btnshopping_Click" Width="58px" />
        </td>
    </tr>
    <tr>
        <td class="auto-style7">
            <asp:Label ID="lblp_code" runat="server" CssClass="auto-style8"></asp:Label>
&nbsp;<asp:Label ID="lblc_id" runat="server" CssClass="auto-style8"></asp:Label>
        </td>
        <td class="auto-style2">&nbsp;</td>
        <td class="auto-style4">
            <asp:Label ID="lblmsg" runat="server" Font-Bold="True" ForeColor="Red"></asp:Label>
        </td>
        <td>&nbsp;</td>
    </tr>
</table>


