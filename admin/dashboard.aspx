<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/admin/Admin.Master" AutoEventWireup="true" CodeFile="dashboard.aspx.cs" Inherits="socialvista.admin.Dashboard" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Chart.js for Admin Analytics -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    
    <div class="dashboard-grid-top">
        <!-- 2x2 Stats Grid -->
        <div class="stats-2x2">
            <!-- Total Users (Dark) -->
            <div class="stat-box dark">
                <div class="stat-header">
                    <div class="stat-icon"><i class="fa-solid fa-users"></i></div>
                    
                </div>
                <div class="stat-value">
                    <span class="stat-label-text">Total Users</span>
                    <h3>14,250</h3>
                    <div class="stat-change pos">+4% <span class="stat-label">(30 days)</span></div>
                </div>
            </div>

            <!-- Active Traders (White) -->
            <div class="stat-box white">
                <div class="stat-header">
                    <div class="stat-icon"><i class="fa-solid fa-arrow-up-right-dots"></i></div>
                    
                </div>
                <div class="stat-value">
                    <span class="stat-label-text">Active Traders</span>
                    <h3>8,432</h3>
                    <div class="stat-change pos">+12% <span class="stat-label">(30 days)</span></div>
                </div>
            </div>

            <!-- Total Volume (White) -->
            <div class="stat-box white">
                <div class="stat-header">
                    <div class="stat-icon"><i class="fa-solid fa-sack-dollar"></i></div>
                    
                </div>
                <div class="stat-value">
                    <span class="stat-label-text">Total Volume</span>
                    <h3>$2.4M</h3>
                    <div class="stat-change neg">-2% <span class="stat-label">(30 days)</span></div>
                </div>
            </div>

            <!-- Pending Tickets (Green) -->
            <div class="stat-box green">
                <div class="stat-header">
                    <div class="stat-icon"><i class="fa-solid fa-triangle-exclamation"></i></div>
                    
                </div>
                <div class="stat-value">
                    <span class="stat-label-text">Pending Tickets</span>
                    <h3>24</h3>
                    <div class="stat-change pos">+4% <span class="stat-label">(30 days)</span></div>
                </div>
            </div>
        </div>

        <!-- Right Tall Chart -->
        <div class="tall-chart-card">
            <h3>Crypto Statistics</h3>
            <div class="chart-wrapper-tall">
                <canvas id="growthChart"></canvas>
            </div>
        </div>
    </div>

    <!-- Bottom Row (3 Columns) -->
    <div class="dashboard-grid-bottom">
        
        <!-- Wide Card: System Activity -->
        <div class="bottom-card white card-wide">
            <div class="card-title-row">
                <h3>Market Overview</h3>
                <div class="btn-group">
                    <span class="time-filter">Week <strong>Month</strong> Year</span>
                </div>
            </div>
            <div class="chart-wrapper-wide">
                <canvas id="marketChart"></canvas>
            </div>
        </div>

        <!-- Narrow Card 1: System Alerts -->
        <div class="bottom-card white">
            <div class="card-title-row">
                <h3>System Alerts</h3>
                
            </div>
            <div class="alert-status-box">
                <i class="fa-solid fa-server"></i> Server Status <i class="fa-solid fa-chevron-down"></i>
            </div>
            <table class="custom-table">
                <tr><th>Alert</th><th>Node</th><th>Status</th></tr>
                <tr><td>CPU High</td><td>Node 03</td><td class="text-warning">95%</td></tr>
                <tr><td>Logins</td><td>API</td><td class="text-danger">Failed</td></tr>
                <tr><td>Backup</td><td>DB 01</td><td class="text-success">Done</td></tr>
                <tr><td>Memory</td><td>Node 01</td><td class="text-dark">Stable</td></tr>
                <tr><td>Network</td><td>Edge</td><td class="text-dark">Stable</td></tr>
            </table>
            <a href="#" class="btn-view-all btn-transparent">View All <i class="fa-solid fa-arrow-right"></i></a>
        </div>

        <!-- Narrow Card 2: Recent Logins (Green) -->
        <div class="bottom-card green">
            <div class="card-title-row">
                <h3>Recent Logins</h3>
                <i class="fa-solid fa-ellipsis icon-muted"></i>
            </div>
            <div class="alert-status-box">
                <i class="fa-solid fa-shield-halved"></i> Admin Access <i class="fa-solid fa-chevron-down"></i>
            </div>
            <table class="custom-table">
                <tr><th>User</th><th>IP</th><th>Time</th></tr>
                <tr><td>SuperUser</td><td>192.168.1.5</td><td>14:00</td></tr>
                <tr><td>Admin_02</td><td>10.0.0.4</td><td>12:30</td></tr>
                <tr><td>Support_1</td><td>10.0.0.12</td><td>11:45</td></tr>
                <tr><td>Support_2</td><td>10.0.0.12</td><td>09:15</td></tr>
                <tr><td>SuperUser</td><td>192.168.1.5</td><td>08:00</td></tr>
            </table>
            <a href="#" class="btn-view-all">View All <i class="fa-solid fa-arrow-right"></i></a>
        </div>

    </div>

</asp:Content>

<asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
</asp:Content>
