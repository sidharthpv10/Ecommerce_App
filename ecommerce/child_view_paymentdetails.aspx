<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_view_paymentdetails.aspx.cs" Inherits="ecommerce.child_view_paymentdetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Container for centering and padding */
        .payment-container {
            display: flex;
            justify-content: center;
            padding: 50px 20px;
        }

        /* Card-style container for GridView */
        .payment-card {
            width: 90%;
            max-width: 1000px;
            background: #fff;
            border-radius: 15px;
            padding: 30px 20px;
            box-shadow: 0 6px 14px rgba(0, 0, 0, 0.1);
        }

        /* GridView styling */
        .payment-gridview {
            width: 100%;
            border-collapse: collapse;
        }

        .payment-gridview th, .payment-gridview td {
            padding: 12px 15px;
            text-align: center;
        }

        .payment-gridview th {
            background-color: #f5f5f5;
            font-weight: 600;
        }

        .payment-gridview tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .payment-gridview tr:hover {
            background-color: #eef6ff;
        }

        /* Edit dropdown styling */
        .payment-gridview select {
            padding: 5px 10px;
            border-radius: 5px;
        }

        /* Optional: Edit button alignment */
        .payment-gridview .edit-button {
            padding: 5px 10px;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="payment-container">
        <div class="payment-card">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="order_id"
                CssClass="payment-gridview"
                OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                OnRowEditing="GridView1_RowEditing" 
                OnRowUpdating="GridView1_RowUpdating">
                <Columns>
                    <asp:BoundField DataField="user_name" HeaderText="User Name" />
                    <asp:BoundField DataField="product_name" HeaderText="Product Name" />
                    <asp:BoundField DataField="order_qty" HeaderText="Order Quantity" />
                    <asp:BoundField DataField="subtotal" HeaderText="SubTotal" />
                    <asp:TemplateField HeaderText="Order Status">
                        <EditItemTemplate>
                            <asp:DropDownList ID="dropdwn" runat="server">
                                <asp:ListItem Value="1">Paid</asp:ListItem>
                                <asp:ListItem Value="2">Delivered</asp:ListItem>
                            </asp:DropDownList>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("order_status") %>'></asp:Label>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="date" HeaderText="Date" />
                    <asp:CommandField ShowEditButton="True" ButtonType="Button" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
