<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="WUCprojects.ascx.cs" Inherits="GoldChance.WUCproject" %>
<style type="text/css">
    .auto-style1 {
        width: 55%;
        height: 514px;
    }
    .auto-style2 {
        text-align: center;
    }
    .auto-style3 {
        text-decoration: underline;
        font-size: xx-large;
    }
    .auto-style6 {
        margin-left: 1px;
    }
    .auto-style8 {
        width: 552px;
    }
    .auto-style9 {
        width: 487px;
    }
    .auto-style10 {
        width: 566px;
    }
</style>

<table class="auto-style1">
    <tr>
        <td class="auto-style2" colspan="3">
            <strong>
            <asp:Label ID="Label1" runat="server" CssClass="auto-style3" Font-Names="Britannic Bold" Font-Size="X-Large" ForeColor="Gold" Text="Welcome Small Projects"></asp:Label>
            </strong>
        </td>
    </tr>
    <tr>
        <td class="auto-style10">
            <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Project Id"></asp:Label>
        </td>
        <td class="auto-style9">
            <asp:TextBox ID="txtprojectid" runat="server"></asp:TextBox>
&nbsp;<asp:Button ID="btnnew" runat="server" OnClick="btnnew_Click" Text="New" />
        </td>
        <td class="auto-style8" rowspan="3">
            <asp:Image ID="imageproject" runat="server" CssClass="auto-style6" Height="144px" Width="240px" />
        </td>
    </tr>
    <tr>
        <td class="auto-style10">
            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Project Name"></asp:Label>
        </td>
        <td class="auto-style9">
            <asp:TextBox ID="txtprojectname" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style10">
            <asp:Label ID="Label4" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Image"></asp:Label>
        </td>
        <td class="auto-style9">
            <asp:FileUpload ID="fupimage" runat="server" Width="345px" />
        </td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="2">
            <asp:Button ID="btninsert" runat="server" OnClick="btnadd_Click" Text="Add" />
&nbsp;<asp:Button ID="btnupdate" runat="server" OnClick="btnupdate_Click" Text="Update" />
&nbsp;<asp:Button ID="btndelete" runat="server" OnClick="btndelete_Click" Text="Delete" />
        </td>
        <td class="auto-style8">&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="2">
            <asp:TextBox ID="txtsearch" runat="server"></asp:TextBox>
&nbsp;
            <asp:Button ID="btnsearch" runat="server" OnClick="btnsearch_Click" Text="Search" />
        </td>
        <td class="auto-style8">&nbsp;</td>
    </tr>
    <tr>
        <td colspan="3">
            <asp:GridView ID="gdvproject" runat="server" AllowPaging="True" AutoGenerateColumns="False" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" HorizontalAlign="Center" PageSize="6" OnPageIndexChanging="gdvproject_PageIndexChanging" OnSelectedIndexChanged="gdvproject_SelectedIndexChanged">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:CommandField ButtonType="Button" HeaderText="Select" SelectText="&gt;&gt;&gt;" ShowSelectButton="True" />
                    <asp:BoundField DataField="C_Id" HeaderText="Project Id" />
                    <asp:BoundField DataField="C_Name" HeaderText="Project Name" />
                </Columns>
                <FooterStyle BackColor="#CCCCCC" />
                <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                <SortedAscendingHeaderStyle BackColor="Gray" />
                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                <SortedDescendingHeaderStyle BackColor="#383838" />
            </asp:GridView>
        </td>
    </tr>
    <tr>
        <td class="auto-style10">&nbsp;</td>
        <td class="auto-style9">&nbsp;</td>
        <td class="auto-style8">&nbsp;</td>
    </tr>
</table>

