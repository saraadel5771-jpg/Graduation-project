<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="WUCshoppingcart.ascx.cs" Inherits="GoldChance.WUCshoppingcart" %>
<style type="text/css">
    .auto-style1 {
        width: 80%;
        height: 889px;
    }
    .auto-style2 {
        text-align: center;
    }
    .auto-style3 {
        font-size: x-large;
        text-decoration: underline;
    }
</style>
<table class="auto-style1">
    <tr>
        <td class="auto-style2"><strong>
            <asp:Label ID="Label1" runat="server" CssClass="auto-style3" Font-Names="Tahoma" ForeColor="Gold" Text="Shopping cart"></asp:Label>
            </strong></td>
    </tr>
    <tr>
        <td>
            <asp:GridView ID="gdvshopping" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#999999" BorderStyle="Solid" BorderWidth="1px" CellPadding="3" ForeColor="Black" Width="1091px">
                <AlternatingRowStyle BackColor="#CCCCCC" />
                <Columns>
                    <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
                    <asp:BoundField DataField="ProductPrice" HeaderText="Price" />
                    <asp:BoundField DataField="ProductSize" HeaderText="Size" />
                    <asp:BoundField DataField="ProductQuantity" HeaderText="Quantity" />
                    <asp:BoundField DataField="SubTotal" HeaderText="Total" />
                    <asp:BoundField DataField="ProjectId" HeaderText="Project" />
                    <asp:BoundField DataField="ProductCode" HeaderText="Product Code" />
                    <asp:TemplateField HeaderText="Image">
                        <ItemTemplate>
                            <div class="auto-style2">
                                <asp:Image ID="Image1" runat="server" Height="134px" ImageUrl='<%# "~\\Product image\\"+Eval("ProductCode").ToString().Trim()+".jpg" %>' Width="200px" />
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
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
        <td class="auto-style2">
            <asp:ImageButton ID="btnshopping" runat="server" Height="76px" ImageUrl="~/pngtree-shopping-cart-icon-design-image_2286202.jpg" OnClick="btnshopping_Click" Width="106px" />
        </td>
    </tr>
</table>



