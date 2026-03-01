<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_view_cart.aspx.cs" Inherits="ecommerce.child_view_cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cart-container {
            width: 90%;
            margin: 0 auto;
            padding-top: 30px;
        }

        .cart-card {
            background: #fff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0px 0px 15px rgba(0,0,0,0.1);
        }

        .action-area {
            text-align: center;
            margin-top: 25px;
        }

        .action-area asp\:Button {
            padding: 10px 30px;
            font-size: 16px;
            border-radius: 8px;
        }

        .info-label {
            text-align: center;
            margin-top: 15px;
            display: block;
        }

        .gridview-wrapper {
            margin-top: 20px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="cart-container">
        <div class="cart-card">

            <div class="gridview-wrapper">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                    DataKeyNames="cart_id"
                    CssClass="table table-bordered table-hover w-100"
                    CellPadding="10"
                    GridLines="None"
                    OnRowCancelingEdit="GridView1_RowCancelingEdit"
                    OnRowDataBound="GridView1_RowDataBound"
                    OnRowDeleting="GridView1_RowDeleting"
                    OnRowEditing="GridView1_RowEditing"
                    OnRowUpdating="GridView1_RowUpdating">

                    <Columns>
                        <asp:CommandField ShowEditButton="True" />
                        <asp:CommandField ShowDeleteButton="True" />

                        <asp:TemplateField HeaderText="Product Name">
                            <ItemTemplate>
                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("product_name") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Price">
                            <ItemTemplate>
                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("product_prize") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Quantity">
                            <EditItemTemplate>
                                <asp:DropDownList ID="dropdwn" runat="server"></asp:DropDownList>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Label3" runat="server" Text='<%# Eval("quantity") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Subtotal">
                            <ItemTemplate>
                                <asp:Label ID="Label4" runat="server" Text='<%# Eval("subtotal") %>' />
                            </ItemTemplate>
                        </asp:TemplateField>

                    </Columns>

                    <EmptyDataTemplate>
                        <div style="padding:40px; text-align:center; font-size:18px;">
                            Your cart is empty.
                        </div>
                    </EmptyDataTemplate>

                </asp:GridView>
            </div>

            <div class="action-area">
                <asp:Button ID="Button1" runat="server" Text="Confirm" OnClick="Button1_Click" />
            </div>

            <asp:Label ID="Label5" runat="server" CssClass="info-label" Visible="False"></asp:Label>

        </div>
    </div>

</asp:Content>
