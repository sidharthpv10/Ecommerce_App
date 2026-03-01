<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_accountpage.aspx.cs" Inherits="ecommerce.child_accountpage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .account-container {
            width: 85%;
            margin: 30px auto;
            padding: 20px;
        }

        .account-card {
            background: #fff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0px 0px 15px rgba(0,0,0,0.1);
        }

        .account-section {
            margin-bottom: 25px;
        }

        .account-section label {
            display: inline-block;
            width: 150px;
            font-weight: bold;
        }

        .account-section input, 
        .account-section select {
            width: 220px;
            padding: 6px;
        }

        .button-area {
            margin-top: 20px;
            text-align: center;
        }

        .info-label {
            display: block;
            margin-top: 10px;
            text-align: center;
        }

        .existing-account-link {
            margin-top: 15px;
            text-align: center;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="account-container">
        <div class="account-card">

            <!-- Add New Account View -->
            <asp:MultiView ID="MultiView1" runat="server">
                <asp:View ID="View1" runat="server">
                    <div class="account-section">
                        <label for="DropDownList2">Bank Name</label>
                        <asp:DropDownList ID="DropDownList2" runat="server">
                            <asp:ListItem Value="1">Canara Bank</asp:ListItem>
                            <asp:ListItem Value="2">SBI</asp:ListItem>
                            <asp:ListItem Value="3">HDFC Bank</asp:ListItem>
                            <asp:ListItem Value="4">Federal Bank</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="account-section">
                        <label for="DropDownList1">Account Type</label>
                        <asp:DropDownList ID="DropDownList1" runat="server">
                            <asp:ListItem Value="1">Savings</asp:ListItem>
                            <asp:ListItem Value="2">Current</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="account-section">
                        <label for="TextBox2">Account Number</label>
                        <asp:TextBox ID="TextBox2" runat="server" AutoPostBack="True" OnTextChanged="TextBox2_TextChanged" ValidationGroup="accval"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox2" ErrorMessage="Enter Account Number In Numbers" ValidationExpression="^\d+$" ValidationGroup="accval"></asp:RegularExpressionValidator>
                        <asp:Label ID="Label6" runat="server" Text="Label" Visible="False" class="info-label"></asp:Label>
                    </div>

                    <div class="account-section">
                        <label for="TextBox3">Balance Amount</label>
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox3" ErrorMessage="Enter Balance Amount"></asp:RequiredFieldValidator>
                    </div>

                    <div class="button-area">
                        <asp:Button ID="Button1" runat="server" Text="Add Account" OnClick="Button1_Click" />
                    </div>

                    <div class="existing-account-link">
                        <asp:Label ID="Label5" runat="server" Text="Label" Visible="False" class="info-label"></asp:Label>
                        <br />
                        <asp:LinkButton ID="LinkButton1" runat="server" OnClick="LinkButton1_Click" CausesValidation="False">Existing Account</asp:LinkButton>
                    </div>
                </asp:View>

                <!-- Existing Account View -->
                <asp:View ID="View2" runat="server">
                    <div class="account-section">
                        <label for="DropDownList3">Select Account</label>
                        <asp:DropDownList ID="DropDownList3" runat="server" AutoPostBack="True" OnSelectedIndexChanged="DropDownList3_SelectedIndexChanged"></asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="DropDownList3" ErrorMessage="Select An Account" InitialValue="--select--"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Panel ID="Panel1" runat="server" class="account-section">
                        <label>Bank Name:</label>
                        <asp:Label ID="Label8" runat="server" Text="Label" Visible="False"></asp:Label>
                    </asp:Panel>

                    <div class="button-area">
                        <asp:Button ID="Button2" runat="server" Text="Pay" OnClick="Button2_Click" />
                        <asp:Label ID="Label9" runat="server" Text="Label" Visible="False" class="info-label"></asp:Label>
                    </div>
                </asp:View>
            </asp:MultiView>

        </div>
    </div>
</asp:Content>
