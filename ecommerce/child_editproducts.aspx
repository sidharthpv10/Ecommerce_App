<%@ Page Title="Edit Products" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_editproducts.aspx.cs" Inherits="ecommerce.child_editproducts" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: #fff7f0;
        }

        .page-container {
            width: 95%;
            max-width: 1200px;
            margin: 30px auto;
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            padding: 25px 30px;
        }

        h2 {
            text-align: center;
            font-weight: 600;
            color: #e67300; /* orange color */
            margin-bottom: 25px;
        }

        .gridview {
            width: 100%;
            border-collapse: collapse;
            font-size: 15px;
        }

        /* Header */
        .gridview th {
            background-color: #ff9933; /* orange header */
            color: white;
            padding: 12px;
            text-align: center;
            border: 1px solid #e6e6e6;
        }

        /* Cells */
        .gridview td {
            padding: 10px;
            text-align: center;
            border: 1px solid #e6e6e6;
            background-color: #ffffff; /* white rows */
            vertical-align: middle;
        }

        /* Hover effect */
        .gridview tr:hover td {
            background-color: #fff4e0; /* light orange hover */
            transition: 0.3s;
        }

        .form-control, .form-select, .file-upload {
            width: 90%;
            padding: 6px;
            border-radius: 6px;
            border: 1px solid #ccc;
            background-color: #fff;
        }

        .btn-edit {
            background-color: #ff9933;
            color: white;
            border: none;
            border-radius: 6px;
            padding: 6px 12px;
            cursor: pointer;
            font-weight: 500;
        }

        .btn-edit:hover {
            background-color: #e67300;
        }

        .photo-img {
            height: 75px;
            width: 94px;
            border-radius: 8px;
            border: 1px solid #ccc;
        }

        .req {
            color: red;
            font-size: 12px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-container">
        <h2>Edit Products</h2>

        <asp:GridView ID="GridView1" runat="server" 
            AutoGenerateColumns="False" 
            DataKeyNames="product_id"
            CssClass="gridview"
            OnRowCancelingEdit="GridView1_RowCancelingEdit"
            OnRowEditing="GridView1_RowEditing"
            OnRowUpdating="GridView1_RowUpdating">

            <Columns>
                <asp:TemplateField HeaderText="Product Name">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtname" runat="server" CssClass="form-control"></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("product_name") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Product Price">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtprize" runat="server" CssClass="form-control"></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label2" runat="server" Text='<%# Eval("product_prize") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Specification">
                    <EditItemTemplate>
                        <asp:TextBox ID="txtspec" runat="server" CssClass="form-control"></asp:TextBox>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label3" runat="server" Text='<%# Eval("product_spec") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Image">
                    <EditItemTemplate>
                        <div style="text-align:center;">
                            <asp:FileUpload ID="fileupld" runat="server" CssClass="file-upload" />
                            <br />
                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                                ControlToValidate="fileupld" ErrorMessage="Upload Photo" CssClass="req"></asp:RequiredFieldValidator>
                        </div>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Image ID="Image1" runat="server" CssClass="photo-img" ImageUrl='<%# Eval("product_photo") %>' />
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Stock">
                    <EditItemTemplate>
                        <asp:DropDownList ID="dropdwn" runat="server" CssClass="form-select"></asp:DropDownList>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label4" runat="server" Text='<%# Eval("stock_qty") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Status">
                    <EditItemTemplate>
                        <asp:DropDownList ID="dropdwnsts" runat="server" CssClass="form-select">
                            <asp:ListItem>Available</asp:ListItem>
                            <asp:ListItem>Unavailable</asp:ListItem>
                        </asp:DropDownList>
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Label ID="Label5" runat="server" Text='<%# Eval("status") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:CommandField ShowEditButton="True" ButtonType="Button" 
                    EditText="Edit" CancelText="Cancel" UpdateText="Update"
                    ControlStyle-CssClass="btn-edit" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
