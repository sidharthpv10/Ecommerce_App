<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_addcategory.aspx.cs" Inherits="ecommerce.child_addcategory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            background: linear-gradient(135deg, #fff7e6, #ffe0b3);
            font-family: "Segoe UI", sans-serif;
        }

        .category-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 90vh;
        }

        .category-card {
            background-color: #ffffff;
            width: 480px;
            padding: 40px 45px;
            border-radius: 20px;
            box-shadow: 0 6px 25px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .category-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
        }

        .category-card h2 {
            text-align: center;
            color: #ff9933;
            font-weight: bold;
            margin-bottom: 30px;
        }

        .form-label {
            font-weight: 600;
            color: #333;
            margin-bottom: 6px;
            display: block;
        }

        .form-control {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
            transition: border-color 0.3s;
            font-size: 15px;
        }

        .form-control:focus {
            border-color: #ff9933;
            outline: none;
        }

        .upload-box {
            background-color: #fafafa;
            padding: 12px;
            border: 2px dashed #ccc;
            border-radius: 10px;
            text-align: center;
            transition: border-color 0.3s;
        }

        .upload-box:hover {
            border-color: #ff9933;
        }

        .btn-insert {
            background-color: #ff9933;
            border: none;
            color: white;
            padding: 10px;
            width: 100%;
            border-radius: 8px;
            font-weight: bold;
            font-size: 16px;
            margin-top: 18px;
            transition: background 0.3s;
        }

        .btn-insert:hover {
            background-color: #ff6600;
        }

        .message {
            text-align: center;
            color: green;
            margin-top: 15px;
            font-weight: 600;
        }

        .error-message {
            color: red;
            font-size: 13px;
        }

        @media (max-width: 500px) {
            .category-card {
                width: 90%;
                padding: 30px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="category-wrapper">
        <div class="category-card">
            <h2>📦 Add New Category</h2>

            <div>
                <label class="form-label">Category Name</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Enter category name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" CssClass="error-message" ErrorMessage="* Please enter a category name"></asp:RequiredFieldValidator>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Description</label>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="Enter category description"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2" CssClass="error-message" ErrorMessage="* Please enter a description"></asp:RequiredFieldValidator>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Image</label>
                <div class="upload-box">
                    <asp:FileUpload ID="FileUpload1" runat="server" />
                </div>
                <asp:CustomValidator ID="CustomValidator1" runat="server" CssClass="error-message" ErrorMessage="* Please upload an image" OnServerValidate="CustomValidator1_ServerValidate"></asp:CustomValidator>
            </div>

            <asp:Button ID="Button1" runat="server" CssClass="btn-insert" Text="➕ Add Category" OnClick="Button1_Click" />

            <asp:Label ID="Label4" runat="server" CssClass="message" Visible="False"></asp:Label>
        </div>
    </div>
</asp:Content>
