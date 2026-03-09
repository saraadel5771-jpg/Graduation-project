<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="WUCproduct.ascx.cs" Inherits="GoldChance.WUCproduct" %>
<style type="text/css">
    .auto-style1 {
        width: 59%;
        height: 473px;
    }
    .auto-style2 {
        text-align: center;
    }
    .auto-style3 {
        width: 183px;
    }
    .auto-style4 {
        text-decoration: underline;
    }
    .auto-style5 {
        width: 183px;
        height: 31px;
    }
    .auto-style6 {
        height: 31px;
    }
    .auto-style7 {
        width: 196px;
    }
    .auto-style8 {
        height: 31px;
        width: 196px;
    }
</style>

<table class="auto-style1">
    <tr>
        <td class="auto-style2" colspan="3">
            <asp:Label ID="Label8" runat="server" CssClass="auto-style4" Font-Names="Tahoma" Font-Size="XX-Large" ForeColor="Gold" Text="Welcome Product Page" Font-Bold="True"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label9" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Product Code"></asp:Label>
        </td>
        <td class="auto-style7">
            <asp:TextBox ID="txtproductcode" runat="server" Width="76px"></asp:TextBox>
            <asp:Button ID="btnnew" runat="server" Font-Names="Forte" OnClick="btnnew_Click" Text="New" />
        </td>
        <td rowspan="5">
            <asp:Image ID="imagepro" runat="server" Height="142px" Width="178px" />
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label10" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Product Name"></asp:Label>
        </td>
        <td class="auto-style7">
            <asp:TextBox ID="txtproductname" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label11" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Price"></asp:Label>
        </td>
        <td class="auto-style7">
            <asp:TextBox ID="txtprice" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label12" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Size"></asp:Label>
        </td>
        <td class="auto-style7">
            <asp:TextBox ID="txtsize" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label16" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Quantity"></asp:Label>
        </td>
        <td class="auto-style7">
            <asp:TextBox ID="txtquantity" runat="server"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label14" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Description"></asp:Label>
        </td>
        <td class="auto-style7">
            <asp:TextBox ID="txtdescription" runat="server"></asp:TextBox>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label15" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Project"></asp:Label>
        </td>
        <td class="auto-style7">
            <asp:DropDownList ID="ddlcategory" runat="server" DataSourceID="SqlDataSource1" DataTextField="C_Name" DataValueField="C_Id" Font-Bold="True" Width="177px">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [Category]"></asp:SqlDataSource>
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:Label ID="Label17" runat="server" Font-Bold="True" Font-Names="Modern No. 20" Font-Size="Large" Text="Image"></asp:Label>
        </td>
        <td class="auto-style7">
            <asp:FileUpload ID="fupimage" runat="server" />
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="2">
            <asp:TextBox ID="txtsearch" runat="server"></asp:TextBox>
&nbsp;<asp:Button ID="btnsearch" runat="server" OnClick="btnsearch_Click" Text="Search" />
        </td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="2">
            <asp:Button ID="btninsert" runat="server" Font-Names="Forte" OnClick="btninsert_Click" Text="Add" />
&nbsp;<asp:Button ID="btnupdate" runat="server" Font-Names="Forte" OnClick="btnupdate_Click" Text="Update" />
&nbsp;<asp:Button ID="btndelete" runat="server" Font-Names="Forte" OnClick="btndelete_Click" Text="Delete" />
&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
    <tr>
        <td class="auto-style2" colspan="3">
            <asp:GridView ID="gdvproduct" runat="server" AllowPaging="True" AutoGenerateColumns="False" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" GridLines="Vertical" Height="238px" HorizontalAlign="Center" OnPageIndexChanging="gdvproduct_PageIndexChanging" OnSelectedIndexChanged="gdvproduct_SelectedIndexChanged1" PageSize="6" Width="498px">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:CommandField ButtonType="Button" HeaderText="Select" SelectText="&gt;&gt;&gt;" ShowSelectButton="True" />
                    <asp:BoundField DataField="P_Code" HeaderText="Product Code" />
                    <asp:BoundField DataField="P_Name" HeaderText="Product Name" />
                    <asp:BoundField DataField="P_Price" HeaderText="Price" />
                    <asp:BoundField DataField="P_Size" HeaderText="Size" />
                    <asp:BoundField DataField="P_Quantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="P_Description" HeaderText="Description" />
                    <asp:BoundField DataField="C_Id" HeaderText="Project" />
                </Columns>
                <FooterStyle BackColor="#CCCCCC" />
                <HeaderStyle BackColor="Black" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#999999" ForeColor="Black" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#000099" Font-Bold="True" ForeColor="White" />
                <SortedAscendingCellStyle BackColor="#F1F1F1" />
                <SortedAscendingHeaderStyle BackColor="#808080" />
                <SortedDescendingCellStyle BackColor="#CAC9C9" />
                <SortedDescendingHeaderStyle BackColor="#383838" />
            </asp:GridView>
        </td>
    </tr>
    <tr>
        <td class="auto-style5">&nbsp;</td>
        <td class="auto-style8"></td>
        <td class="auto-style6"></td>
    </tr>
</table>

