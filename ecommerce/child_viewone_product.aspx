<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_viewone_product.aspx.cs" Inherits="ecommerce.child_viewone_product" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Page Styling */
        .product-detail-section {
            background-color: #fffaf5;
            padding: 60px 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 80vh;
        }

        /* Product Card */
        .product-detail-card {
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-wrap: wrap;
            max-width: 900px;
            width: 100%;
            overflow: hidden;
            transition: transform 0.3s ease;
        }

        .product-detail-card:hover {
            transform: translateY(-5px);
        }

        /* Image Section */
        .product-image {
            flex: 1 1 45%;
            background-color: #fff6ef;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 25px;
        }

        .product-image img {
            width: 100%;
            max-width: 350px;
            height: auto;
            border-radius: 10px;
            transition: transform 0.3s;
        }

        .product-image img:hover {
            transform: scale(1.05);
        }

        /* Details Section */
        .product-info {
            flex: 1 1 55%;
            padding: 30px 40px;
        }

        .product-name {
            font-size: 28px;
            font-weight: 700;
            color: #ff6600;
            margin-bottom: 15px;
        }

        .product-price {
            font-size: 22px;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
        }

        .product-desc {
            color: #666;
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        /* Quantity dropdown */
        .quantity-select {
            width: 120px;
            padding: 8px 10px;
            border: 2px solid #ff6600;
            border-radius: 6px;
            font-size: 15px;
            outline: none;
            color: #333;
            background-color: #fff;
            margin-bottom: 25px;
            transition: all 0.3s ease;
        }

        .quantity-select:hover {
            border-color: #e85b00;
        }

        /* Add to Cart Button */
        .add-cart-btn {
            background-color: #ff6600;
            color: #fff;
            border: none;
            border-radius: 8px;
            padding: 12px 24px;
            font-size: 16px;
            cursor: pointer;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .add-cart-btn:hover {
            background-color: #e85b00;
            transform: scale(1.05);
        }

        @media (max-width: 768px) {
            .product-detail-card {
                flex-direction: column;
                text-align: center;
            }

            .product-image {
                padding: 20px;
            }

            .product-info {
                padding: 25px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="product-detail-section">
        <div class="product-detail-card">
            <!-- Product Image -->
            <div class="product-image">
                <asp:ImageButton ID="ImageButton1" runat="server" Height="300px" Width="300px" />
            </div>

            <!-- Product Details -->
            <div class="product-info">
                <asp:Label ID="lablname" runat="server" Text="Product Name" CssClass="product-name"></asp:Label>
                <asp:Label ID="lablprize" runat="server" Text="₹ 0.00" CssClass="product-price"></asp:Label>
                <asp:Label ID="labldesc" runat="server" Text="Product Description" CssClass="product-desc"></asp:Label>

                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="quantity-select">
                </asp:DropDownList>

                <br />
                <asp:Button ID="Button1" runat="server" Text="Add to Cart" CssClass="add-cart-btn" OnClick="Button1_Click" />
                <asp:Button ID="Button2" runat="server" OnClick="Button2_Click" Text="Continue" />
                <asp:Button ID="Button3" runat="server" OnClick="Button3_Click" Text="View Cart" />
                <asp:Label ID="Label1" runat="server" Text="Label" Visible="False"></asp:Label>
            </div>
        </div>
    </div>
</asp:Content>
