<%@ Page Title="My Complaints" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="MyComplaints.aspx.cs" Inherits="BeCivic.MyComplaints" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2 class="title">My Complaints</h2>

    <asp:GridView ID="gvComplaints" runat="server" AutoGenerateColumns="False" CssClass="grid"
        HeaderStyle-CssClass="grid-header"
        RowStyle-CssClass="grid-row"
        AlternatingRowStyle-CssClass="grid-alt"
        OnRowDataBound="gvComplaints_RowDataBound">

        <Columns>

            <asp:BoundField DataField="complaint_id" HeaderText="ID" />

            <asp:BoundField DataField="title" HeaderText="Title" />

            <asp:BoundField DataField="category" HeaderText="Category" />

            <asp:BoundField DataField="location" HeaderText="Location" />

            <asp:BoundField DataField="created_at" HeaderText="Date" DataFormatString="{0:dd-MM-yyyy}" />

            <asp:TemplateField HeaderText="Status">
                <ItemTemplate>
                    <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("status") %>' CssClass="status-label"></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <asp:Image ID="imgComplaint" runat="server"
                        ImageUrl='<%# Eval("image_path") %>'
                        Width="80px" Height="80px"
                        Visible='<%# Eval("image_path").ToString() != "" %>' />
                </ItemTemplate>
            </asp:TemplateField>

        </Columns>

    </asp:GridView>

    <style>
        .title {
            text-align: center;
            color: #2f66d0;
            margin-bottom: 20px;
        }

        .grid {
            width: 95%;
            margin: auto;
            border-collapse: collapse;
        }

        .grid-header {
            background-color: #2f66d0;
            color: white;
            font-weight: bold;
        }

        .grid-row {
            background-color: #f2f2f2;
        }

        .grid-alt {
            background-color: #e6e6e6;
        }

        .status-label {
            padding: 5px 10px;
            border-radius: 10px;
            color: white;
            font-weight: bold;
        }
    </style>

</asp:Content>