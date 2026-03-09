<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="WUCsignup.ascx.cs" Inherits="GoldChance.WUCsignup" %>
<style type="text/css">
    .auto-style1 {
        width: 77%;
        height: 393px;
    }
    .auto-style2 {
        text-align: center;
    }
    .auto-style3 {
        width: 248px;
    }
    .auto-style4 {
        text-decoration: underline;
    }
    .auto-style5 {
        width: 248px;
        height: 33px;
    }
    .auto-style7 {
        width: 342px;
    }
    .auto-style8 {
        height: 33px;
        width: 342px;
    }
    .auto-style9 {
        width: 49px;
    }
    .auto-style10 {
        width: 49px;
        height: 33px;
    }
</style>

<table class="auto-style1">
    <tr>
        <td class="auto-style2" colspan="3">
            <asp:Label ID="Label1" runat="server" CssClass="auto-style4" Font-Bold="False" Font-Names="Forte" Font-Size="X-Large" Text="Welcome Signup" ForeColor="Gold"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Andalus" Font-Size="Medium" Text="User name"></asp:Label>
        </td>
        <td class="auto-style9">
            <asp:TextBox ID="txtusername" runat="server" AutoPostBack="True"></asp:TextBox>
        </td>
        <td class="auto-style7">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtusername" ErrorMessage="Please enter your name !!" Font-Bold="True" Font-Names="Modern No. 20" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style5">
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Andalus" Font-Size="Medium" Text="Password"></asp:Label>
        </td>
        <td class="auto-style10">
            <asp:TextBox ID="txtpassword" runat="server" TextMode="Password"></asp:TextBox>
        </td>
        <td class="auto-style8">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtpassword" ErrorMessage="Please enter your password !!" Font-Bold="True" Font-Names="Modern No. 20" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Names="Andalus" Font-Size="Medium" Text="confairm password"></asp:Label>
        </td>
        <td class="auto-style9">
            <asp:TextBox ID="txtconpass" runat="server" TextMode="Password"></asp:TextBox>
        </td>
        <td class="auto-style7">
            <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="txtpassword" ControlToValidate="txtconpass" ErrorMessage="Invalid Password !!" Font-Bold="True" Font-Names="Modern No. 20" ForeColor="Red"></asp:CompareValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Names="Andalus" Font-Size="Medium" Text="Address"></asp:Label>
        </td>
        <td class="auto-style9">
            <asp:TextBox ID="txtaddress" runat="server"></asp:TextBox>
        </td>
        <td class="auto-style7">
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtaddress" ErrorMessage="Please enter your address !!" Font-Bold="True" Font-Names="Modern No. 20" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label6" runat="server" Font-Bold="True" Font-Names="Andalus" Font-Size="Medium" Text="Gender"></asp:Label>
        </td>
        <td class="auto-style9">
            <asp:RadioButtonList ID="rblgender" runat="server" Font-Bold="False" Font-Names="Harlow Solid Italic" RepeatDirection="Horizontal" Width="222px">
                <asp:ListItem Selected="True" Value="F">Female</asp:ListItem>
                <asp:ListItem Value="M">Male</asp:ListItem>
            </asp:RadioButtonList>
        </td>
        <td class="auto-style7">&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label7" runat="server" Font-Bold="True" Font-Names="Andalus" Font-Size="Medium" Text="Phone"></asp:Label>
        </td>
        <td class="auto-style9">
            <asp:TextBox ID="txtphone" runat="server"></asp:TextBox>
        </td>
        <td class="auto-style7">
            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtphone" ErrorMessage="000-00000000" Font-Bold="True" Font-Names="Modern No. 20" ForeColor="Red" ValidationExpression="(\(\d{3}\)|\d{3}-)?\d{8}"></asp:RegularExpressionValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label8" runat="server" Font-Bold="True" Font-Names="Andalus" Font-Size="Medium" Text="E-Mail"></asp:Label>
        </td>
        <td class="auto-style9">
            <asp:TextBox ID="txtemail" runat="server"></asp:TextBox>
        </td>
        <td class="auto-style7">
            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtemail" ErrorMessage=".....@..... . ....." Font-Bold="True" Font-Names="Modern No. 20" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
        </td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="2">
            <asp:Button ID="btnsignup" runat="server" Font-Names="Forte" Font-Size="Large" OnClick="btnsignup_Click" Text="Signup" />
        </td>
        <td class="auto-style7">&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style3">&nbsp;</td>
        <td class="auto-style9">&nbsp;</td>
        <td class="auto-style7">&nbsp;</td>
    </tr>
</table>

