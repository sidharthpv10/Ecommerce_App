<%@ Page Title="Login" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child1.aspx.cs" Inherits="ecommerce.child1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
        }

        .login-container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 80vh;
            background: linear-gradient(135deg, #fffaf5, #ffe6cc);
        }

        .login-card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
            padding: 40px 50px;
            width: 400px;
            text-align: center;
            transition: all 0.3s ease;
        }

        .login-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        .login-title {
            font-size: 28px;
            font-weight: bold;
            color: #FF9933;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
            text-align: left;
        }

        .form-group label {
            font-weight: 600;
            color: #444;
            display: block;
            margin-bottom: 6px;
        }

        .form-group input[type="text"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 10px 12px;
            border: 1.5px solid #ccc;
            border-radius: 10px;
            font-size: 15px;
            transition: 0.3s ease;
        }

        .form-group input:focus {
            border-color: #FF9933;
            outline: none;
            box-shadow: 0 0 5px #ffcc99;
        }

        .login-btn {
            width: 100%;
            background: #FF9933;
            border: none;
            border-radius: 10px;
            padding: 12px;
            color: white;
            font-weight: bold;
            font-size: 16px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .login-btn:hover {
            background: #e68a00;
        }

        .links {
            margin-top: 20px;
            display: flex;
            justify-content: space-between;
            font-size: 14px;
        }

        .links a {
            color: #FF9933;
            text-decoration: none;
            font-weight: 600;
        }

        .links a:hover {
            text-decoration: underline;
        }

        .status-label {
            margin-top: 20px;
            color: #e60000;
            font-weight: bold;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-container">
        <div class="login-card">
            <div class="login-title">Login</div>

            <div class="form-group">
                <label for="TextBox1">Email</label>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Enter your email"></asp:TextBox>
            </div>

            <div class="form-group">
                <label for="TextBox2">Password</label>
                <asp:TextBox ID="TextBox2" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter your password"></asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server" Text="Login" CssClass="login-btn" OnClick="Button1_Click" />

            <div class="links">
                <asp:LinkButton ID="linkbtnadmin" runat="server" OnClick="linkbtnadmin_Click">Register as Admin</asp:LinkButton>
                <asp:LinkButton ID="linkbtnusr" runat="server" OnClick="linkbtnusr_Click">Register as User</asp:LinkButton>
            </div>

            <asp:Label ID="Label3" runat="server" CssClass="status-label"></asp:Label>
        </div>
    </div>
</asp:Content>
