<%@ Page Title="Dashboard Overview" Language="C#" MasterPageFile="~/user/User.Master" AutoEventWireup="true" CodeFile="index.aspx.cs" Inherits="socialvista.user.Index" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Chart.js for Portfolio Graph -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dashboard-header">
        <div>
            <h2>Welcome back, Alex!</h2>
            <p>Here is your portfolio summary for today.</p>
        </div>
        <div class="header-actions">
            <button type="button" class="btn btn-primary"><i class="fa-solid fa-plus"></i> Deposit</button>
            <button type="button" class="btn btn-outline"><i class="fa-solid fa-arrow-right-arrow-left"></i> Trade</button>
        </div>
    </div>

    <!-- Stats Grid -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon" style="background: rgba(108,99,255,0.1); color: #6c63ff;">
                <i class="fa-solid fa-wallet"></i>
            </div>
            <div class="stat-info">
                <span>Total Balance</span>
                <h3>$24,562.00</h3>
            </div>
            <div class="stat-badge positive">
                <i class="fa-solid fa-arrow-trend-up"></i> +2.5%
            </div>
        </div>
        
        <div class="stat-card">
            <div class="stat-icon" style="background: rgba(0,212,255,0.1); color: #00d4ff;">
                <i class="fa-solid fa-chart-line"></i>
            </div>
            <div class="stat-info">
                <span>Total Profit</span>
                <h3>$4,230.50</h3>
            </div>
            <div class="stat-badge positive">
                <i class="fa-solid fa-arrow-trend-up"></i> +1.2%
            </div>
        </div>

        <div class="stat-card">
            <div class="stat-icon" style="background: rgba(255,107,107,0.1); color: #ff6b6b;">
                <i class="fa-solid fa-arrow-right-arrow-left"></i>
            </div>
            <div class="stat-info">
                <span>Open Trades</span>
                <h3>14</h3>
            </div>
        </div>
    </div>

    <div class="dashboard-row">
        <!-- Chart Section -->
        <div class="dashboard-card col-lg-8">
            <div class="card-header">
                <h3>Portfolio Overview</h3>
                <div class="card-tools">
                    <select class="custom-select">
                        <option>Last 7 Days</option>
                        <option>Last 30 Days</option>
                        <option>This Year</option>
                    </select>
                </div>
            </div>
            <div class="card-body">
                <canvas id="portfolioChart" height="280"></canvas>
            </div>
        </div>

        <!-- Recent Transactions -->
        <div class="dashboard-card col-lg-4">
            <div class="card-header">
                <h3>Recent Activity</h3>
                <a href="#" class="btn-link">View All</a>
            </div>
            <div class="card-body p-0">
                <div class="activity-list">
                    <div class="activity-item">
                        <div class="activity-icon bg-green"><i class="fa-brands fa-bitcoin"></i></div>
                        <div class="activity-details">
                            <h4>Bought BTC</h4>
                            <span>Today, 10:24 AM</span>
                        </div>
                        <div class="activity-amount negative">
                            -$1,200.00
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon bg-blue"><i class="fa-brands fa-ethereum"></i></div>
                        <div class="activity-details">
                            <h4>Sold ETH</h4>
                            <span>Yesterday, 02:15 PM</span>
                        </div>
                        <div class="activity-amount positive">
                            +$850.00
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon bg-purple"><i class="fa-solid fa-building-columns"></i></div>
                        <div class="activity-details">
                            <h4>Deposit</h4>
                            <span>May 18, 09:00 AM</span>
                        </div>
                        <div class="activity-amount positive">
                            +$5,000.00
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon bg-orange"><i class="fa-solid fa-bolt"></i></div>
                        <div class="activity-details">
                            <h4>Copy Trade: TraderX</h4>
                            <span>May 17, 11:45 AM</span>
                        </div>
                        <div class="activity-amount negative">
                            -$450.00
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
    <!-- Inline script to init chart -->
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            initPortfolioChart();
        });
    </script>
</asp:Content>
