<%@ Page Title="" Language="C#" MasterPageFile="~/main_page.Master" AutoEventWireup="true" CodeBehind="child_usrinterface.aspx.cs" Inherits="ecommerce.child_usrinterface" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* --- Section Container --- */
        .page-section {
            padding: 60px 20px;
            text-align: center;
            background: linear-gradient(180deg, #fff8f0 0%, #ffffff 100%);
        }

        /* --- Section Heading --- */
        .section-title {
            font-size: 34px;
            font-weight: 800;
            color: #ff6600;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 1.2px;
            position: relative;
            display: inline-block;
        }

        .section-title::after {
            content: "";
            position: absolute;
            width: 70%;
            height: 4px;
            background-color: #ff6600;
            bottom: -10px;
            left: 15%;
            border-radius: 6px;
            transition: all 0.3s ease;
        }

        .section-title:hover::after {
            width: 100%;
            left: 0;
        }

        /* --- Tagline under heading --- */
        .section-subtitle {
            color: #6c757d;
            font-size: 16px;
            margin-bottom: 40px;
            font-style: italic;
        }

        /* --- Category Container --- */
        .category-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 35px;
            padding: 0 10px;
        }

        /* --- Category Card --- */
        .category-card {
            width: 230px;
            background: #ffffff;
            border-radius: 15px;
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            text-align: center;
            overflow: hidden;
            border-top: 4px solid #ff6600;
        }

        .category-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        .category-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-top-left-radius: 15px;
            border-top-right-radius: 15px;
            transition: transform 0.4s ease;
        }

        .category-card:hover img {
            transform: scale(1.05);
        }

        /* --- Category Name --- */
        .category-name {
            display: block;
            font-weight: 700;
            font-size: 18px;
            color: #333;
            margin: 12px 0 6px;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .category-name:hover {
            color: #ff6600;
            text-decoration: underline;
        }

        /* --- Category Description --- */
        .category-desc {
            display: block;
            font-size: 14px;
            color: #6c757d;
            padding: 0 15px 18px;
        }

        /* --- Responsive Design --- */
        @media (max-width: 992px) {
            .category-card {
                width: 45%;
            }
        }

        @media (max-width: 576px) {
            .category-card {
                width: 100%;
            }

            .section-title {
                font-size: 28px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-section">
        <h2 class="section-title">Explore Categories</h2>
        <p class="section-subtitle">Find what you love from a variety of collections</p>

        <div class="category-container">
            <asp:DataList ID="DataList1" runat="server" RepeatColumns="5" RepeatDirection="Horizontal">
                <ItemTemplate>
                    <div class="category-card">
                        <asp:ImageButton 
                            ID="ImageButton1" 
                            runat="server" 
                            CommandArgument='<%# Eval("category_id") %>' 
                            ImageUrl='<%# Eval("photo") %>' 
                            OnCommand="ImageButton1_Command" />

                        <asp:LinkButton 
                            ID="linkbtnname" 
                            runat="server" 
                            CommandArgument='<%# Eval("category_id") %>' 
                            OnCommand="linkbtnname_Command" 
                            Text='<%# Eval("category_name") %>' 
                            CssClass="category-name" />

                        <asp:LinkButton 
                            ID="linkbtndesc" 
                            runat="server" 
                            CommandArgument='<%# Eval("category_id") %>' 
                            OnCommand="linkbtndesc_Command" 
                            Text='<%# Eval("description") %>' 
                            CssClass="category-desc" />
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </div>
</asp:Content>
