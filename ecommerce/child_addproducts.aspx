<%@ Page Title="Add Products" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_addproducts.aspx.cs" Inherits="ecommerce.child_addproducts" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <!-- Bootstrap included via master page or CDN -->
    <style>
        .form-card {
            max-width: 600px;
            margin: 50px auto;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0,0,0,0.1);
            background: #ffffff;
            transition: all 0.3s ease;
        }

        .form-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 20px rgba(0,0,0,0.15);
        }

        .form-title {
            text-align: center;
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 30px;
            font-size: 26px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            font-weight: 500;
            color: #34495e;
        }

        .form-control {
            border-radius: 8px;
            border: 1px solid #ccc;
            padding: 10px;
            width: 100%;
        }

        .btn-insert {
            width: 100%;
            background: linear-gradient(90deg, #007bff, #00bfff);
            border: none;
            color: white;
            font-weight: 600;
            border-radius: 8px;
            padding: 10px 0;
            transition: 0.3s;
        }

        .btn-insert:hover {
            background: linear-gradient(90deg, #0066cc, #0099cc);
        }

        .validator {
            color: #e74c3c;
            font-size: 14px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="form-card">
        <h2 class="form-title">Add New Product</h2>

        <!-- Category -->
        <div class="form-group">
            <label for="DropDownList1">Category</label>
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control" AutoPostBack="True">
            </asp:DropDownList>
            <asp:CustomValidator ID="CustomValidator1" runat="server" 
                ControlToValidate="DropDownList1"
                ErrorMessage="Select a category"
                CssClass="validator">
            </asp:CustomValidator>
        </div>

        <!-- Name -->
        <div class="form-group">
            <label for="TextBox1">Product Name</label>
            <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Enter product name"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                ControlToValidate="TextBox1" ErrorMessage="Product name is required" CssClass="validator">
            </asp:RequiredFieldValidator>
        </div>

        <!-- Price -->
        <div class="form-group">
            <label for="TextBox2">Price (₹)</label>
            <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="Enter price"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                ControlToValidate="TextBox2" ErrorMessage="Price is required" CssClass="validator">
            </asp:RequiredFieldValidator>
        </div>

        <!-- Description -->
        <div class="form-group">
            <label for="TextBox3">Description</label>
            <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Enter product description"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                ControlToValidate="TextBox3" ErrorMessage="Description is required" CssClass="validator">
            </asp:RequiredFieldValidator>
        </div>

        <!-- Image Upload -->
        <div class="form-group">
            <label for="FileUpload1">Product Image</label>
            <asp:FileUpload ID="FileUpload1" runat="server" CssClass="form-control" />
            <asp:CustomValidator ID="CustomValidator3" runat="server"
                ErrorMessage="Please upload an image"
                CssClass="validator"
                OnServerValidate="CustomValidator3_ServerValidate">
            </asp:CustomValidator>
        </div>

        <!-- Stock -->
        <div class="form-group">
            <label for="DropDownList2">Stock Status</label>
            <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-control">
                <asp:ListItem Value="">-- Select --</asp:ListItem>
                <asp:ListItem Value="In Stock">In Stock</asp:ListItem>
                <asp:ListItem Value="Out of Stock">Out of Stock</asp:ListItem>
            </asp:DropDownList>
            <asp:CustomValidator ID="CustomValidator2" runat="server" 
                ControlToValidate="DropDownList2"
                ErrorMessage="Select stock status"
                CssClass="validator">
            </asp:CustomValidator>
        </div>

        <!-- Submit Button -->
        <asp:Button ID="Button1" runat="server" Text="Add Product" CssClass="btn btn-insert" OnClick="Button1_Click" />

        <!-- Confirmation Label -->
        <asp:Label ID="Label8" runat="server" Text="" Visible="False" CssClass="text-success d-block text-center mt-3"></asp:Label>
    </div>

</asp:Content>
