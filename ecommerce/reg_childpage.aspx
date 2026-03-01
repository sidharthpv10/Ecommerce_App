<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="reg_childpage.aspx.cs" Inherits="ecommerce.reg_childpage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        body {
            background: linear-gradient(135deg, #f8f9fa, #ffe6cc);
            font-family: 'Segoe UI', sans-serif;
        }

        .register-container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 85vh;
        }

        .register-card {
            background: white;
            padding: 40px 50px;
            border-radius: 20px;
            box-shadow: 0px 6px 20px rgba(0, 0, 0, 0.1);
            width: 420px;
        }

        .register-card h2 {
            text-align: center;
            color: #ff9933;
            margin-bottom: 30px;
            font-weight: bold;
        }

        .form-label {
            font-weight: 600;
            color: #555;
            margin-bottom: 5px;
            display: block;
        }

        .form-control {
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
            outline: none;
            transition: border-color 0.3s;
        }

        .form-control:focus {
            border-color: #ff9933;
        }

        .register-btn {
            background-color: #ff9933;
            color: white;
            border: none;
            padding: 10px;
            width: 100%;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            margin-top: 15px;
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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="register-container">
        <div class="register-card">
            <h2>🛍️ Create an Account</h2>

            <div>
                <label class="form-label">Name</label>
                <asp:TextBox ID="TextBox1" CssClass="form-control" runat="server" placeholder="Enter your name"></asp:TextBox>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Phone</label>
                <asp:TextBox ID="TextBox2" CssClass="form-control" runat="server" placeholder="Enter your phone number"></asp:TextBox>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Address</label>
                <asp:TextBox ID="TextBox3" CssClass="form-control" runat="server" placeholder="Enter your address"></asp:TextBox>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Email</label>
                <asp:TextBox ID="TextBox4" CssClass="form-control" runat="server" placeholder="Enter your email"></asp:TextBox>
            </div>

            <div style="margin-top: 15px;">
                <label class="form-label">Password</label>
                <asp:TextBox ID="TextBox5" CssClass="form-control" runat="server" TextMode="Password" placeholder="Enter your password"></asp:TextBox>
            </div>

            <asp:Button ID="Button1" runat="server" CssClass="register-btn" Text="Register" OnClick="Button1_Click" />

            <asp:Label ID="Label10" runat="server" CssClass="message" Visible="False"></asp:Label>
        </div>
    </div>

</asp:Content>
