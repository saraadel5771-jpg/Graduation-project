<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="WUCprojectsview.ascx.cs" Inherits="GoldChance.WUCcategoryview" %>
<style type="text/css">
    .auto-style1 {
        height: 28px;
        text-align: center;
    }
    .auto-style2 {
        text-decoration: underline;
        color: #FFFFFF;
        font-size: xx-large;
        font-family: serif;
    }
    .auto-style3 {
        text-align: center;
    }
    .auto-style4 {
        width: 100%;
    }
    .auto-style5 {
        height: 31px;
    }
</style>
<table>
    <tr>
        <td class="auto-style1" style="background-color: #FFFFFF; background-repeat: repeat">
            <asp:Label ID="Label1" runat="server" CssClass="auto-style2" Font-Names="Tahoma" Font-Size="XX-Large" Text="Projects View" Font-Bold="True" ForeColor="Gold"></asp:Label>
        </td>
    </tr>
    <tr>
        <td class="auto-style3">
            <asp:DataList ID="DataList1" runat="server" CellPadding="15" CellSpacing="15" DataKeyField="C_Id" DataSourceID="SqlDataSource1" RepeatColumns="4" OnSelectedIndexChanged="DataList1_SelectedIndexChanged">
                <ItemTemplate>
                    <table class="auto-style4">
                        <tr>
                            <td>
                                <a href="Productview.aspx?C_Id=<%#Eval("C_Id") %>">
                                <asp:Image ID="Image1" runat="server" Height="184px" ImageUrl='<%# "~\\projectimage\\"+Eval("C_Id").ToString().Trim()+".jpg" %>' Width="256px" />
                                    </a>
                            </td>
                        </tr>
                        <tr>
                            <td class="auto-style5"><strong>
                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("C_Name") %>'></asp:Label>
                                </strong></td>
                        </tr>
                    </table>
                </ItemTemplate>
            </asp:DataList>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand=""></asp:SqlDataSource>
        </td>
    </tr>
</table>


