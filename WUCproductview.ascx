<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="WUCproductview.ascx.cs" Inherits="GoldChance.WUCproductview" %>
<style type="text/css">

    .auto-style3 {
        text-align: center;
    }
    .auto-style4 {
        width: 100%;
    }
    .auto-style5 {
        text-decoration: underline;
    }
</style>

<table>
    <tr>
        <td class="auto-style3" style="background-color: #FFFFFF; background-repeat: repeat">
            <asp:Label ID="Label1" runat="server" CssClass="auto-style5" Font-Names="Tahoma" Font-Size="X-Large" Text="Product View" Font-Bold="True" ForeColor="Gold"></asp:Label>
        </td>
    </tr>
    <tr>
        <td>
            <div class="auto-style3">
                <asp:DataList ID="DataList1" runat="server" CellPadding="10" CellSpacing="10" DataKeyField="P_Code" DataSourceID="SqlDataSource1" RepeatColumns="4">
                    <ItemTemplate>
                        <div class="auto-style3">
                            <table class="auto-style4">
                                <tr>
                                    <td>
                                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("P_Name") %>'></asp:Label>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <a href="productdetails.aspx?P_Code=<%#Eval("P_Code") %>">
                                        <asp:Image ID="Image1" runat="server" Height="103px" ImageUrl='<%# "~\\Product image\\"+Eval("P_Code").ToString().Trim()+".jpg" %>' Width="145px" />
                                        </a>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <asp:Label ID="Label3" runat="server" Text='<%# Eval("P_Price") %>'></asp:Label>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </ItemTemplate>
                </asp:DataList>
            </div>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand=""></asp:SqlDataSource>
        </td>
    </tr>
</table>

