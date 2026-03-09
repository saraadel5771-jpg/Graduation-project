<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="WUClogin.ascx.cs" Inherits="GoldChance.WUClogin" %>
<style type="text/css">
    .auto-style1 {
        width: 58%;
        height: 257px;
    }
    .auto-style2 {
        text-align: center;
    }
    .auto-style3 {
        width: 100%;
        text-decoration: underline;
    }
    .auto-style4 {
        width: 212px;
    }
    .auto-style5 {
        width: 205px;
    }
    .auto-style6 {
        width: 779px;
    }
</style>

<table class="auto-style1">
    <tr>
        <td class="auto-style2" colspan="3">
            <asp:Label ID="Label1" runat="server" CssClass="auto-style3" Font-Bold="False" Font-Names="Forte" Font-Size="X-Large" Text="Welcome Login" ForeColor="Gold"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style4">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="User name"></asp:Label>
        </td>
        <td class="auto-style5">
            <asp:TextBox ID="txtusername" runat="server"></asp:TextBox>
        </td>
        <td rowspan="3" class="auto-style6">
            <asp:Image ID="Image1" runat="server" Height="95px" ImageUrl="~/login-icon-39414.png" Width="189px" />
        </td>
    </tr>
    <tr>
        <td class="auto-style4">
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Password"></asp:Label>
        </td>
        <td class="auto-style5">
            <asp:TextBox ID="txtpassword" runat="server" TextMode="Password"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td colspan="2">
            <asp:CheckBox ID="chkremember" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Text="Remember Me" OnCheckedChanged="chkremember_CheckedChanged" />
        </td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="2">
            <asp:Button ID="btnlogin" runat="server" Font-Bold="True" Font-Names="Forte" Font-Size="Large" Text="Login" OnClick="btnlogin_Click" />
        </td>
        <td class="auto-style6">&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style4">&nbsp;</td>
        <td class="auto-style5">&nbsp;</td>
        <td class="auto-style6">&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style4">&nbsp;</td>
        <td class="auto-style5">&nbsp;</td>
        <td class="auto-style6">&nbsp;</td>
    </tr>
</table>

