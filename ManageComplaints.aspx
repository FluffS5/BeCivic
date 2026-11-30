<%@ Page Title="Manage Complaints" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ManageComplaints.aspx.cs" Inherits="BeCivic.ManageComplaints" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2 style="text-align:center; margin-bottom:20px;">Manage Complaints</h2>

    <asp:Label ID="lblMsg" runat="server" Font-Bold="true"
        style="display:block; text-align:center; margin-bottom:10px;"></asp:Label>

    <!-- 🔍 FILTER SECTION START -->
    <div style="margin-bottom:20px; text-align:center;">

        Status:
        <asp:DropDownList ID="ddlStatusFilter" runat="server">
            <asp:ListItem Value="">All</asp:ListItem>
            <asp:ListItem>Pending</asp:ListItem>
            <asp:ListItem>In Progress</asp:ListItem>
            <asp:ListItem>Resolved</asp:ListItem>
            <asp:ListItem>Rejected</asp:ListItem>
        </asp:DropDownList>

        Category:
        <asp:DropDownList ID="ddlCategoryFilter" runat="server">
            <asp:ListItem Value="">All</asp:ListItem>
        </asp:DropDownList>

        From:
        <asp:TextBox ID="txtFromDate" runat="server" TextMode="Date"></asp:TextBox>

        To:
        <asp:TextBox ID="txtToDate" runat="server" TextMode="Date"></asp:TextBox>

        Search:
        <asp:TextBox ID="txtSearch" runat="server" placeholder="Keyword"></asp:TextBox>

        <asp:Button ID="btnFilter" runat="server" Text="Apply" OnClick="btnFilter_Click" />
        <asp:Button ID="btnReset" runat="server" Text="Reset" OnClick="btnReset_Click" />

    </div>
    <!-- 🔍 FILTER SECTION END -->

    <asp:GridView ID="gvManage" runat="server" AutoGenerateColumns="False" CssClass="grid"
        OnRowCommand="gvManage_RowCommand"
        OnRowDataBound="gvManage_RowDataBound">

        <Columns>

            <asp:BoundField DataField="complaint_id" HeaderText="ID" />
            <asp:BoundField DataField="title" HeaderText="Title" />
            <asp:BoundField DataField="category" HeaderText="Category" />
            <asp:BoundField DataField="location" HeaderText="Location" />
            <asp:BoundField DataField="status" HeaderText="Current Status" />

            <asp:TemplateField HeaderText="Update Status">
                <ItemTemplate>
                    <asp:DropDownList ID="ddlStatus" runat="server">
                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                        <asp:ListItem Text="In Progress" Value="In Progress"></asp:ListItem>
                        <asp:ListItem Text="Resolved" Value="Resolved"></asp:ListItem>
                    </asp:DropDownList>

                    <asp:Button ID="btnUpdate" runat="server" Text="Update"
                        CommandName="UpdateStatus"
                        CommandArgument='<%# Eval("complaint_id") %>' />
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Delete">
                <ItemTemplate>
                    <asp:Button ID="btnDelete" runat="server" Text="Delete"
                        CommandName="DeleteComplaint"
                        CommandArgument='<%# Eval("complaint_id") %>'
                        OnClientClick="return confirm('This action is irreversible. Do you really want to delete this complaint?');" />
                </ItemTemplate>
            </asp:TemplateField>

        </Columns>

    </asp:GridView>

    <style>
        .grid { width:100%; border-collapse:collapse; }
        .grid th { background:#1e3a8a; color:white; padding:10px; }
        .grid td { padding:10px; border:1px solid #ccc; text-align:center; }
        .grid tr:nth-child(even) { background:#f2f2f2; }

        select, input[type=text], input[type=date] {
            padding:5px;
            border-radius:5px;
            margin:2px;
        }

        input[type=submit] {
            padding:5px 10px;
            background:#3b82f6;
            color:white;
            border:none;
            border-radius:5px;
            cursor:pointer;
        }

        input[type=submit]:hover {
            background:#1e3a8a;
        }
    </style>

</asp:Content>