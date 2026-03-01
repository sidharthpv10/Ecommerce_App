<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_bill_page.aspx.cs" Inherits="ecommerce.child_bill_page" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .bill-container {
            width: 85%;
            margin: 30px auto;
        }

        .bill-card {
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 0px 15px rgba(0,0,0,0.1);
        }

        .bill-header {
            text-align: center;
            margin-bottom: 20px;
        }

        .bill-table {
            margin-top: 15px;
        }

        .info-row {
            margin-top: 20px;
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #ddd;
        }

        .payment-btn {
            margin-top: 25px;
            text-align: center;
        }

        .payment-btn asp\:Button {
            padding: 10px 30px;
            font-size: 16px;
            border-radius: 8px;
        }
    </style>
</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="bill-container">
        <div class="bill-card">

            <!-- Bill Header -->
            <div class="bill-header">
                <h3>Your Bill Details</h3>
            </div>

            <!-- GRIDVIEW -->
            <div class="bill-table">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                    CssClass="table table-bordered w-100" CellPadding="10" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="product_name" HeaderText="Product Name" />
                        <asp:BoundField DataField="product_prize" HeaderText="Product Price" />
                        <asp:BoundField DataField="order_qty" HeaderText="Quantity" />
                        <asp:BoundField DataField="subtotal" HeaderText="Subtotal" />
                        <asp:BoundField DataField="date" HeaderText="Date" />
                    </Columns>
                </asp:GridView>
            </div>

            <!-- User Info -->
            <div class="info-row">
                <asp:Label ID="Label1" runat="server" Text="Customer Name:"></asp:Label>
                <asp:Label ID="Label3" runat="server" Text="Label"></asp:Label>
            </div>

            <!-- Grand Total -->
            <div class="info-row">
                <asp:Label ID="Label2" runat="server" Text="Grand Total:"></asp:Label>
                <asp:Label ID="Label4" runat="server" Text="Label"></asp:Label>
            </div>

            <!-- Payment Button -->
            <div class="payment-btn">
                <asp:Button ID="Button1" runat="server" Text="Proceed to Payment" OnClick="Button1_Click" />
            </div>

        </div>
    </div>

</asp:Content>
