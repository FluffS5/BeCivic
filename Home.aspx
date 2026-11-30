<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="BeCivic.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <!-- STATS BAR -->
    <div class="stats-bar">
        <div>Total Complaints : <asp:Label ID="lblTotal" runat="server" /></div>
        <div>Pending : <asp:Label ID="lblPending" runat="server" /></div>
        <div>Resolved : <asp:Label ID="lblResolved" runat="server" /></div>
    </div>

    <!-- WELCOME -->
    <div class="welcome">
        Welcome!!
    </div>

    <!-- ACTION CARDS -->
    <div class="card-container">

        <!-- REPORT ISSUE -->
        <asp:Panel CssClass="card" runat="server" onclick="location.href='ReportIssue.aspx'">
            <img src="images/report.png" class="card-img" />
            <div class="card-text">Report Issue</div>
        </asp:Panel>

        <!-- VIEW COMPLAINT -->
        <asp:Panel CssClass="card" runat="server" onclick="location.href='MyComplaints.aspx'">
            <img src="images/view.png" class="card-img" />
            <div class="card-text">View Complaint</div>
        </asp:Panel>

    </div>

    <!-- STYLING -->
    <style>
        .stats-bar {
            background-color: #3aa0c8;
            display: flex;
            justify-content: space-around;
            padding: 10px;
            font-weight: bold;
            font-size: 18px;
        }

        .welcome {
            text-align: center;
            font-size: 45px;
            color: #2f66d0;
            font-weight: bold;
            margin: 20px 0;
            text-shadow: 2px 2px 5px gray;
        }

        .card-container {
            display: flex;
            justify-content: space-evenly;
            margin-top: 40px;
        }

        .card {
            background-color: #dfe3ec;
            padding: 30px;
            border-radius: 10px;
            text-align: center;
            cursor: pointer;
            transition: 0.3s;
            width: 300px;
        }

        .card:hover {
            transform: scale(1.05);
        }

        .card-img {
            width: 200px;
            height: 200px;
        }

        .card-text {
            margin-top: 15px;
            font-size: 22px;
            font-weight: bold;
        }
    </style>

</asp:Content>
