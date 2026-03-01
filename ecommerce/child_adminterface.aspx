<%@ Page Title="Admin Interface" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_adminterface.aspx.cs" Inherits="ecommerce.child_adminterface" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Dashboard Grid */
        .dashboard-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 30px;
            padding: 40px;
            justify-items: center;
        }

        /* Card Styles */
        .dashboard-card {
            width: 220px;
            background: #fff;
            border-radius: 15px;
            box-shadow: 0 6px 14px rgba(0,0,0,0.1);
            transition: all 0.3s ease;
            text-align: center;
            padding: 25px 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: space-between;
        }

        .dashboard-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }

        /* Image Styles */
        .dashboard-img {
            width: 100px;
            height: 100px;
            object-fit: contain;
            margin-bottom: 15px;
            transition: transform 0.3s ease;
        }

        .dashboard-card:hover .dashboard-img {
            transform: scale(1.08);
        }

        /* Link Styles */
        .dashboard-link {
            display: block;
            font-size: 16px;
            font-weight: 600;
            color: #007bff;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .dashboard-link:hover {
            color: #0056b3;
            text-decoration: underline;
        }

        /* Dashboard Title */
        .dashboard-title {
            text-align: center;
            font-size: 30px;
            color: #2c3e50;
            font-weight: 600;
            margin-top: 30px;
            margin-bottom: 30px;
        }

        /* Bottom Links Section */
        .dashboard-bottom-links {
            display: flex;
            justify-content: center;
            gap: 50px;
            margin-top: 40px;
        }

        .dashboard-bottom-links .link-button {
            font-size: 16px;
            font-weight: 600;
            color: #007bff;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .dashboard-bottom-links .link-button:hover {
            color: #0056b3;
            text-decoration: underline;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <h2 class="dashboard-title">Admin Dashboard</h2>

    <div class="dashboard-container">

        <!-- Add Category -->
        <div class="dashboard-card">
            <asp:ImageButton ID="ImageButton1" runat="server" 
                ImageUrl="add_cat.png" 
                AlternateText="Add Category"
                CssClass="dashboard-img"
                OnClick="ImageButton1_Click" />
            <asp:LinkButton ID="LinkButton1" runat="server" CssClass="dashboard-link" OnClick="LinkButton1_Click">
                Add Category
            </asp:LinkButton>
        </div>

        <!-- Edit Category -->
        <div class="dashboard-card">
            <asp:ImageButton ID="ImageButton2" runat="server" 
                ImageUrl="edit_category.png" 
                AlternateText="Edit Category"
                CssClass="dashboard-img"
                OnClick="ImageButton2_Click" />
            <asp:LinkButton ID="LinkButton2" runat="server" CssClass="dashboard-link" OnClick="LinkButton2_Click">
                Edit Category
            </asp:LinkButton>
        </div>

        <!-- Add Products -->
        <div class="dashboard-card">
            <asp:ImageButton ID="ImageButton5" runat="server" 
                ImageUrl="add_product.png" 
                AlternateText="Add Products"
                CssClass="dashboard-img"
                OnClick="ImageButton3_Click" />
            <asp:LinkButton ID="LinkButton5" runat="server" CssClass="dashboard-link" OnClick="LinkButton3_Click">
                Add Products
            </asp:LinkButton>
        </div>

        <!-- Edit Products -->
        <div class="dashboard-card">
            <asp:ImageButton ID="ImageButton4" runat="server" 
                ImageUrl="edit_pro.jpg" 
                AlternateText="Edit Products"
                CssClass="dashboard-img"
                OnClick="ImageButton4_Click" />
            <asp:LinkButton ID="LinkButton4" runat="server" CssClass="dashboard-link" OnClick="LinkButton4_Click">
                Edit Products
            </asp:LinkButton>
        </div>

    </div>

    <!-- Bottom Links -->
    <div class="dashboard-bottom-links">
        <asp:LinkButton ID="LinkButton6" runat="server" CssClass="link-button" OnClick="LinkButton6_Click">View Payment Details</asp:LinkButton>
        <asp:LinkButton ID="LinkButton7" runat="server" CssClass="link-button" OnClick="LinkButton7_Click">View Feedback</asp:LinkButton>
    </div>

</asp:Content>
