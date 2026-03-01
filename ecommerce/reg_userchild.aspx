<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="reg_userchild.aspx.cs" Inherits="ecommerce.reg_userchild" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            background: linear-gradient(135deg, #fff7e6, #ffe0b3);
            font-family: "Segoe UI", sans-serif;
        }

        .register-wrapper {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 90vh;
        }

        .register-card {
            background-color: #ffffff;
            width: 440px;
            padding: 40px 45px;
            border-radius: 18px;
            box-shadow: 0 5px 25px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease;
        }

        .register-card:hover {
            transform: translateY(-4px);
        }

        .register-card h2 {
            text-align: center;
            color: #ff9933;
            font-weight: bold;
            margin-bottom: 30px;
        }

        .form-label {
            font-weight: 600;
            color: #333;
            display: block;
            margin-bottom: 6px;
        }

        .form-control {
            width: 100%;
            padding: 10px 12px;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 15px;
            transition: border-color 0.3s;
        }

        .form-control:focus {
            border-color: #ff9933;
            outline: none;
        }

        .register-btn {
            background-color: #ff9933;
            border: none;
            color: white;
            padding: 10px;
            width: 100%;
            border-radius: 8px;
            font-weight: 600;
            font-size: 16px;
            margin-top: 18px;
            transition: background 0.3s;
        }

        .register-btn:hover {
            background-color: #ff6600;
        }

        .message {
            text-align: center;
            color: green;
            margin-top: 15px;
            font-weight: 600;
        }

        @media (max-width: 500px) {
            .register-card {
                width: 90%;
                padding: 30px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="register-wrapper">
        <div class="register-card">
            <h2>🛒 User Registration</h2>

            <div>
                <label class="form-label">Name</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Enter your name"></asp:TextBox>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Phone</label>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="Enter your phone number"></asp:TextBox>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Address</label>
                <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" placeholder="Enter your address"></asp:TextBox>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Pincode</label>
                <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control" placeholder="Enter your pincode"></asp:TextBox>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Email</label>
                <asp:TextBox ID="TextBox5" runat="server" CssClass="form-control" placeholder="Enter your email"></asp:TextBox>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Password</label>
                <asp:TextBox ID="TextBox6" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server" CssClass="register-btn" Text="Register" OnClick="Button1_Click" />

            <asp:Label ID="Label8" runat="server" CssClass="message" Visible="False"></asp:Label>
        </div>
    </div>
</asp:Content>
