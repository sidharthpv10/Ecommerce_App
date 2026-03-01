<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_feedbackpage.aspx.cs" Inherits="ecommerce.child_feedbackpage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .feedback-container {
            width: 60%;
            margin: 40px auto;
        }

        .feedback-card {
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 0px 15px rgba(0,0,0,0.1);
        }

        .feedback-title {
            text-align: center;
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .feedback-textarea {
            width: 100%;
            height: 100px;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ccc;
            resize: none;
            margin-bottom: 10px;
        }

        .feedback-buttons {
            margin-top: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .feedback-label {
            display: block;
            margin-top: 15px;
            text-align: center;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="feedback-container">
        <div class="feedback-card">

            <div class="feedback-title">
                Enter Your Feedback
            </div>

            <!-- Feedback Textbox -->
            <asp:TextBox ID="TextBox1" runat="server" TextMode="MultiLine" CssClass="feedback-textarea"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox1" ErrorMessage="Please Enter Your Feedback" Display="Dynamic"></asp:RequiredFieldValidator>

            <!-- Buttons -->
            <div class="feedback-buttons">
                <asp:Button ID="Button1" runat="server" Text="Send" OnClick="Button1_Click" />
                <asp:LinkButton ID="LinkButton1" runat="server" OnClick="LinkButton1_Click" CausesValidation="False">Continue Shopping</asp:LinkButton>
            </div>

            <!-- Info Label -->
            <asp:Label ID="Label1" runat="server" Text="Label" Visible="False" CssClass="feedback-label"></asp:Label>

        </div>
    </div>
</asp:Content>
