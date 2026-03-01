<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_viewuserfeedback.aspx.cs" Inherits="ecommerce.child_viewuserfeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Container for centering content */
        .feedback-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 40px 20px;
        }

        /* Card-style wrapper for GridView */
        .feedback-card, .reply-card {
            width: 90%;
            max-width: 900px;
            background: #fff;
            border-radius: 15px;
            padding: 25px 20px;
            box-shadow: 0 6px 14px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }

        /* GridView styling */
        .feedback-gridview {
            width: 100%;
            border-collapse: collapse;
        }

        .feedback-gridview th, .feedback-gridview td {
            padding: 12px 10px;
            text-align: center;
        }

        .feedback-gridview th {
            background-color: #f5f5f5;
            font-weight: 600;
        }

        .feedback-gridview tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .feedback-gridview tr:hover {
            background-color: #eef6ff;
        }

        /* Reply form styling */
        .reply-card label {
            font-weight: 600;
        }

        .reply-card input[type="text"], .reply-card textarea {
            width: 100%;
            padding: 8px 10px;
            margin-bottom: 15px;
            border-radius: 5px;
            border: 1px solid #ccc;
            box-sizing: border-box;
        }

        .reply-card textarea {
            resize: vertical;
            min-height: 80px;
        }

        .reply-card .btn-group {
            display: flex;
            justify-content: flex-start;
            gap: 15px;
        }

        .reply-card .btn-group button {
            padding: 8px 18px;
            border-radius: 5px;
            cursor: pointer;
        }

        /* Hidden labels for messages */
        .reply-card .feedback-label {
            color: green;
            font-weight: 600;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="feedback-container">

        <!-- GridView Card -->
        <div class="feedback-card">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="feedback_id"
                CssClass="feedback-gridview"
                OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                OnRowEditing="GridView1_RowEditing" 
                OnRowUpdating="GridView1_RowUpdating">
                <Columns>
                    <asp:BoundField DataField="user_name" HeaderText="User Name" />
                    <asp:BoundField DataField="feedback_message" HeaderText="Feedback Message" />
                    <asp:BoundField DataField="date" HeaderText="Date" />
                    <asp:CommandField HeaderText="Reply Message" ShowEditButton="True" />
                </Columns>
            </asp:GridView>
        </div>

        <!-- Reply Form Card -->
        <asp:Panel ID="Panel1" runat="server" CssClass="reply-card" Visible="False">
            <asp:Label ID="Label7" runat="server" Text="Reply to Feedback" Font-Size="Large" Font-Bold="True" />
            <br /><br />
            <asp:Label ID="Label1" runat="server" Text="User Name"></asp:Label>
            <asp:TextBox ID="txtusrname" runat="server"></asp:TextBox>

            <asp:Label ID="Label2" runat="server" Text="User Email"></asp:Label>
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>

            <asp:Label ID="Label3" runat="server" Text="Admin Name"></asp:Label>
            <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>

            <asp:Label ID="Label4" runat="server" Text="Admin Email"></asp:Label>
            <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>

            <asp:Label ID="Label5" runat="server" Text="Subject"></asp:Label>
            <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox5" ErrorMessage="Enter Subject"></asp:RequiredFieldValidator>

            <asp:Label ID="Label6" runat="server" Text="Reply Message"></asp:Label>
            <asp:TextBox ID="TextBox6" runat="server" TextMode="MultiLine"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox6" ErrorMessage="Enter Reply Message"></asp:RequiredFieldValidator>

            <div class="btn-group">
                <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" Text="Send" />
            </div>

            <asp:Label ID="LabelFeedback" runat="server" CssClass="feedback-label" Visible="False"></asp:Label>
        </asp:Panel>

    </div>
</asp:Content>
