document.addEventListener('DOMContentLoaded', () => {
    // ── Sidebar Toggle ──
    const toggleBtn = document.getElementById('toggleSidebar');
    const closeBtn = document.getElementById('closeSidebar');
    const sidebar = document.getElementById('sidebar');

    if (toggleBtn && sidebar) {
        toggleBtn.addEventListener('click', () => {
            sidebar.classList.add('open');
        });
    }

    if (closeBtn && sidebar) {
        closeBtn.addEventListener('click', () => {
            sidebar.classList.remove('open');
        });
    }

    // Close sidebar on outside click on mobile
    document.addEventListener('click', (e) => {
        if (window.innerWidth <= 1024 && sidebar && sidebar.classList.contains('open')) {
            if (!sidebar.contains(e.target) && !toggleBtn.contains(e.target)) {
                sidebar.classList.remove('open');
            }
        }
    });

    // ── Mobile Search Toggle ──
    const searchToggle = document.getElementById('mobileSearchToggle');
    const searchContainer = document.getElementById('mobileSearchContainer');
    const closeSearch = document.getElementById('closeMobileSearch');

    if (searchToggle && searchContainer) {
        searchToggle.addEventListener('click', () => {
            searchContainer.classList.add('active');
            searchContainer.querySelector('input').focus();
        });
    }

    if (closeSearch && searchContainer) {
        closeSearch.addEventListener('click', () => {
            searchContainer.classList.remove('active');
        });
    }

    // ── Charts Initialization ──
    initMiniCharts();
    initTallChart();
    initWideChart();
});

// Reusable mini sparkline config
function createMiniChart(ctxId, data, color) {
    const ctx = document.getElementById(ctxId);
    if (!ctx) return;
    
    // Gradient fill for sparkline
    const gradient = ctx.getContext('2d').createLinearGradient(0, 0, 0, 40);
    gradient.addColorStop(0, color + '66'); // 40% opacity
    gradient.addColorStop(1, color + '00'); // 0% opacity

    new Chart(ctx, {
        type: 'line',
        data: {
            labels: ['1','2','3','4','5','6','7'],
            datasets: [{
                data: data,
                borderColor: color,
                backgroundColor: gradient,
                borderWidth: 2,
                pointRadius: 0,
                fill: true,
                tension: 0.4
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false }, tooltip: { enabled: false } },
            scales: {
                x: { display: false },
                y: { display: false, min: Math.min(...data) - 5, max: Math.max(...data) + 5 }
            },
            layout: { padding: 0 }
        }
    });
}

function initMiniCharts() {
    createMiniChart('miniChart1', [10, 15, 12, 18, 20, 24, 25], '#ffffff'); // White on dark card
    createMiniChart('miniChart2', [15, 12, 18, 22, 18, 25, 28], '#10b981'); // Green on white card
    createMiniChart('miniChart3', [30, 28, 25, 22, 24, 20, 18], '#ef4444'); // Red on white card
    createMiniChart('miniChart4', [5, 10, 15, 14, 20, 22, 24], '#1a1927');  // Dark on green card
}

function initTallChart() {
    const ctx = document.getElementById('growthChart');
    if (!ctx) return;

    new Chart(ctx, {
        type: 'line',
        data: {
            labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
            datasets: [
                {
                    label: 'BTC',
                    data: [120, 190, 150, 220, 180, 250, 300],
                    borderColor: '#a3e635',
                    borderWidth: 2,
                    pointRadius: 0,
                    tension: 0.4
                },
                {
                    label: 'ETH',
                    data: [80, 120, 100, 150, 130, 180, 200],
                    borderColor: '#6366f1',
                    borderWidth: 2,
                    pointRadius: 0,
                    tension: 0.4
                }
            ]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { display: false },
                tooltip: { mode: 'index', intersect: false }
            },
            scales: {
                x: { grid: { color: 'rgba(255,255,255,0.05)', drawBorder: false }, ticks: { color: '#6b7280' } },
                y: { grid: { color: 'rgba(255,255,255,0.05)', drawBorder: false }, ticks: { display: false } }
            }
        }
    });
}

function initWideChart() {
    const ctx = document.getElementById('marketChart');
    if (!ctx) return;

    new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['01:00', '03:00', '05:00', '07:00', '09:00', '11:00', '13:00', '15:00', '17:00'],
            datasets: [{
                label: 'Volume',
                data: [6500, 6600, 6550, 6620, 6580, 6640, 6600, 6660, 6640],
                backgroundColor: function(context) {
                    const index = context.dataIndex;
                    const value = context.dataset.data[index];
                    return value > 6600 ? '#10b981' : '#c084fc';
                },
                borderRadius: 4
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: { legend: { display: false } },
            scales: {
                x: { grid: { display: false }, ticks: { color: '#9ca3af', font: { size: 10 } } },
                y: { grid: { color: '#f3f4f6' }, ticks: { color: '#9ca3af', font: { size: 10 } }, min: 6400 }
            }
        }
    });
}
