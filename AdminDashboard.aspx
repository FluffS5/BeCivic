<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="BeCivic.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2 style="text-align:center;">BeCivic</h2>

    <!-- STATS -->
    <div style="display:flex; justify-content:space-around; margin:20px 0;">

        <div class="card">Total<br /><asp:Label ID="lblTotal" runat="server" /></div>
        <div class="card">Pending<br /><asp:Label ID="lblPending" runat="server" /></div>
        <div class="card">In Progress<br /><asp:Label ID="lblProgress" runat="server" /></div>
        <div class="card">Resolved<br /><asp:Label ID="lblResolved" runat="server" /></div>

    </div>

    <!-- HIDDEN FIELDS -->
    <asp:HiddenField ID="hfPending" runat="server" />
    <asp:HiddenField ID="hfProgress" runat="server" />
    <asp:HiddenField ID="hfResolved" runat="server" />

    <asp:HiddenField ID="hfRoad" runat="server" />
    <asp:HiddenField ID="hfSanitation" runat="server" />
    <asp:HiddenField ID="hfElectricity" runat="server" />
    <asp:HiddenField ID="hfOther" runat="server" />

    <!-- CHARTS -->
    <div style="display:flex; justify-content:space-around; margin-top:40px;">

        <!-- STATUS CHART -->
        <div style="width:400px;">
            <h3 style="text-align:center;">Complaint Status Distribution</h3>
            <canvas id="statusChart"></canvas>
        </div>

        <!-- CATEGORY CHART -->
        <div style="width:400px;">
            <h3 style="text-align:center;">Category-wise Complaints</h3>
            <canvas id="categoryChart"></canvas>
        </div>

    </div>

    <!-- CHART JS -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <script>
        // STATUS CHART
        var statusChart = new Chart(document.getElementById('statusChart'), {
            type: 'pie',
            data: {
                labels: ['Pending', 'In Progress', 'Resolved'],
                datasets: [{
                    data: [
                        document.getElementById('<%= hfPending.ClientID %>').value,
                        document.getElementById('<%= hfProgress.ClientID %>').value,
                        document.getElementById('<%= hfResolved.ClientID %>').value
                    ]
                }]
            },
            options: {
                plugins: {
                    title: {
                        display: true,
                        text: 'Status Overview'
                    },
                    legend: {
                        position: 'bottom'
                    }
                }
            }
        });

        // CATEGORY CHART
        var categoryChart = new Chart(document.getElementById('categoryChart'), {
            type: 'bar',
            data: {
                labels: ['Road', 'Sanitation', 'Electricity', 'Other'],
                datasets: [{
                    label: 'Complaints',
                    data: [
                        document.getElementById('<%= hfRoad.ClientID %>').value,
                        document.getElementById('<%= hfSanitation.ClientID %>').value,
                        document.getElementById('<%= hfElectricity.ClientID %>').value,
                        document.getElementById('<%= hfOther.ClientID %>').value
                    ]
                }]
            },
            options: {
                plugins: {
                    title: {
                        display: true,
                        text: 'Category Distribution'
                    }
                }
            }
        });
    </script>

    <!-- STYLE -->
    <style>
        .card {
            background: #3b82f6;
            color: white;
            padding: 20px;
            border-radius: 10px;
            width: 150px;
            text-align: center;
            font-size: 18px;
            font-weight: bold;
        }
    </style>

</asp:Content>