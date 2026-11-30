<%@ Page Title="Report Issue" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ReportIssue.aspx.cs" Inherits="BeCivic.ReportIssue" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="form-container">

        <h2>Submit Complaint</h2>

        <!-- TITLE -->
        <label>Title</label>
        <asp:TextBox ID="txtTitle" runat="server" CssClass="input-box" />

        <!-- CATEGORY (FULL WIDTH BUTTON STYLE) -->
        <label>Select appropriate category</label>

        <asp:RadioButtonList ID="rblCategory" runat="server" CssClass="category-list" RepeatDirection="Vertical">
            <asp:ListItem Text="Road Damage" Value="Road Damage" />
            <asp:ListItem Text="Sanitation" Value="Sanitation" />
            <asp:ListItem Text="Electricity" Value="Electricity" />
            <asp:ListItem Text="Other" Value="Other" />
        </asp:RadioButtonList>

        <!-- DESCRIPTION -->
        <label>Description</label>
        <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="4" CssClass="input-box" />

        <!-- LOCATION -->
        <label>Location</label>
        <asp:DropDownList ID="ddlLocation" runat="server" CssClass="input-box">
            <asp:ListItem Text="-- Select City --" Value="" />
            <asp:ListItem>Ranchi</asp:ListItem>
            <asp:ListItem>Jamshedpur</asp:ListItem>
            <asp:ListItem>Dhanbad</asp:ListItem>
            <asp:ListItem>Bokaro</asp:ListItem>
            <asp:ListItem>Hazaribagh</asp:ListItem>
            <asp:ListItem>Deoghar</asp:ListItem>
            <asp:ListItem>Giridih</asp:ListItem>
            <asp:ListItem>Ramgarh</asp:ListItem>
            <asp:ListItem>Chaibasa</asp:ListItem>
        </asp:DropDownList>

        <!-- IMAGE UPLOAD -->
        <label>Upload an image regarding the issue</label>
        <asp:FileUpload ID="fileUpload" runat="server" CssClass="input-box" />

        <!-- SUBMIT BUTTON -->
        <asp:Button ID="btnSubmit" runat="server" Text="Submit" CssClass="submit-btn" OnClick="btnSubmit_Click" />

        <asp:Label ID="lblMsg" runat="server" ForeColor="Green" />

    </div>

    <!-- STYLES -->
    <style>

        .form-container {
            width: 500px;
            margin: 30px auto;
            background-color: #dfe3ec;
            padding: 25px;
            border-radius: 10px;
        }

        h2 {
            color: #2f66d0;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        .input-box {
            width: 100%;
            padding: 8px;
            margin-top: 5px;
            border-radius: 5px;
            border: 1px solid #aaa;
        }

        /* CATEGORY FULL WIDTH BUTTONS */
        .category-list {
            width: 100%;
        }

        .category-list input[type="radio"] {
            display: none;
        }

        .category-list label {
            display: block;
            width: 100%;
            padding: 12px;
            margin: 8px 0;
            background-color: #e0e0e0;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            transition: 0.3s;
        }

        .category-list label:hover {
            background-color: #cfd8dc;
        }

        .category-list input[type="radio"]:checked + label {
            background-color: #2f66d0;
            color: white;
        }

        /* SUBMIT BUTTON */
        .submit-btn {
            width: 100%;
            margin-top: 20px;
            padding: 10px;
            background-color: #2f66d0;
            color: white;
            border: none;
            border-radius: 20px;
            font-size: 16px;
            cursor: pointer;
        }

        .submit-btn:hover {
            background-color: #1d4fb5;
        }

    </style>

</asp:Content>