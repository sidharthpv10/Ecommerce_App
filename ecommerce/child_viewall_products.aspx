<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_viewall_products.aspx.cs" Inherits="ecommerce.child_product_one" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Page Layout */
        .product-page {
            padding: 40px;
            background: #fffaf5;
            text-align: center;
        }

        /* Section Title */
        .product-heading {
            font-size: 30px;
            font-weight: 700;
            color: #ff6600;
            text-transform: uppercase;
            margin-bottom: 35px;
            position: relative;
            display: inline-block;
        }

        .product-heading::after {
            content: "";
            display: block;
            width: 60%;
            height: 3px;
            background: #ff6600;
            margin: 8px auto 0;
            border-radius: 2px;
        }

        /* Product Container */
        .product-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px;
        }

        /* Product Card */
        .product-card {
            width: 240px;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s, box-shadow 0.3s;
            overflow: hidden;
        }

        .product-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
        }

        /* Product Image */
        .product-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            background-color: #fff6ef;
        }

        /* Product Name */
        .product-name {
            font-weight: 600;
            font-size: 17px;
            color: #333;
            text-decoration: none;
            margin-top: 10px;
            display: block;
        }

        .product-name:hover {
            color: #ff6600;
            text-decoration: underline;
        }

        /* Product Price */
        .product-price {
            color: #ff6600;
            font-size: 16px;
            font-weight: bold;
            margin: 6px 0;
        }

        /* Product Description */
        .product-desc {
            color: #666;
            font-size: 14px;
            padding: 0 10px 15px;
            display: block;
            line-height: 1.4;
        }

        @media (max-width: 768px) {
            .product-card {
                width: 45%;
            }
        }

        @media (max-width: 480px) {
            .product-card {
                width: 100%;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="product-page">
        <h2 class="product-heading">View All Products</h2>

        <div class="product-container">
            <asp:DataList ID="DataList1" runat="server" RepeatColumns="5" RepeatDirection="Horizontal">
                <ItemTemplate>
                    <div class="product-card">
                        <asp:ImageButton 
                            ID="ImageButton1" 
                            runat="server" 
                            CommandArgument='<%# Eval("product_id") %>' 
                            ImageUrl='<%# Eval("product_photo") %>' 
                            OnCommand="ImageButton1_Command" />

                        <asp:LinkButton 
                            ID="lnkbtnname" 
                            runat="server" 
                            CommandArgument='<%# Eval("product_id") %>' 
                            OnCommand="lnkbtnname_Command" 
                            Text='<%# Eval("product_name") %>' 
                            CssClass="product-name" />

                        <asp:Label 
                            ID="labelprice" 
                            runat="server" 
                            Text='<%# "₹ " + Eval("product_prize") %>' 
                            CssClass="product-price" />

                        <asp:Label 
                            ID="labeldesc" 
                            runat="server" 
                            Text='<%# Eval("product_spec") %>' 
                            CssClass="product-desc" />
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </div>
</asp:Content>
