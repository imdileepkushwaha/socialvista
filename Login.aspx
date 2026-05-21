<%@ Page Title="Login - SocialVista" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="socialvista.Login" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">

</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- ═══ Animated Background ═══ -->
    <div class="auth-bg">
        <div class="bg-orb bg-orb--1"></div>
        <div class="bg-orb bg-orb--2"></div>
        <div class="bg-orb bg-orb--3"></div>
        <div class="bg-orb bg-orb--4"></div>
        <div class="bg-orb bg-orb--5"></div>
    </div>
    <div class="grid-overlay"></div>

    <!-- ═══ Auth Wrapper ═══ -->
    <div class="auth-wrapper login-page">
        <a href="index.aspx" class="back-home-btn">
            <i class="fa-solid fa-arrow-left"></i>
            <span>Back to Home</span>
        </a>
        <div class="auth-card">

            <!-- ── Left Branding Panel ── -->
            <div class="auth-brand">
                <!-- Floating orbs -->
                <div class="brand-orb brand-orb--1"></div>
                <div class="brand-orb brand-orb--2"></div>
                <div class="brand-orb brand-orb--3"></div>

                <!-- Particles -->
                <div class="particle particle--1"></div>
                <div class="particle particle--2"></div>
                <div class="particle particle--3"></div>
                <div class="particle particle--4"></div>
                <div class="particle particle--5"></div>

                <!-- Geometric decorations -->
                <div class="geo-deco geo-deco--ring"></div>
                <div class="geo-deco geo-deco--diamond"></div>
                <div class="geo-deco geo-deco--triangle"></div>
                <div class="geo-deco geo-deco--dots">
                    <span></span><span></span><span></span>
                    <span></span><span></span><span></span>
                    <span></span><span></span><span></span>
                </div>

                <!-- Brand Content -->
                <div class="brand-content">
                    <div class="logo-wrapper">
                       
                        <div class="brand-logo">SocialVista</div>
                    </div>
                    <p class="brand-tagline">Your premium social trading platform.<br>Smarter insights. Bigger returns.</p>

                    <ul class="brand-features">
                        <li class="brand-feature">
                            <div class="feature-icon">
                                <i class="fa-solid fa-chart-line"></i>
                            </div>
                            <div class="feature-text">
                                <h4>Real-Time Analytics</h4>
                                <p>Live market data with AI-powered signals</p>
                            </div>
                        </li>
                        <li class="brand-feature">
                            <div class="feature-icon feature-icon--cyan">
                                <i class="fa-solid fa-users-gear"></i>
                            </div>
                            <div class="feature-text">
                                <h4>Copy Trading</h4>
                                <p>Follow top traders and mirror their moves</p>
                            </div>
                        </li>
                        <li class="brand-feature">
                            <div class="feature-icon feature-icon--gold">
                                <i class="fa-solid fa-shield-halved"></i>
                            </div>
                            <div class="feature-text">
                                <h4>Bank-Grade Security</h4>
                                <p>256-bit encryption & 2FA authentication</p>
                            </div>
                        </li>
                        <li class="brand-feature">
                            <div class="feature-icon feature-icon--green">
                                <i class="fa-solid fa-bolt"></i>
                            </div>
                            <div class="feature-text">
                                <h4>Lightning Execution</h4>
                                <p>Sub-millisecond order execution speed</p>
                            </div>
                        </li>
                    </ul>
                </div>
            </div>

            <!-- ── Right Form Panel ── -->
            <div class="auth-form-panel">
                <div class="form-header">
                    <h2>Welcome back</h2>
                    <p>Sign in to your trading account</p>
                </div>

                

                <!-- Login Form -->
                <div id="loginForm">
                    <!-- Email -->
                    <div class="input-group">
                        <i class="fa-regular fa-envelope input-group__icon"></i>
                        <input type="email" id="txtEmail" class="input-group__field" placeholder="Email" autocomplete="email" required />
                        <label for="txtEmail" class="input-group__label">Email address</label>
                    </div>

                    <!-- Password -->
                    <div class="input-group">
                        <i class="fa-regular fa-lock input-group__icon"></i>
                        <input type="password" id="txtPassword" class="input-group__field" placeholder="Password" autocomplete="current-password" required />
                        <label for="txtPassword" class="input-group__label">Password</label>
                        <button type="button" class="input-group__toggle" id="btnTogglePass" aria-label="Toggle password visibility">
                            <i class="fa-regular fa-eye"></i>
                        </button>
                    </div>

                    <!-- Remember Me & Forgot Password -->
                    <div class="form-row">
                        <label class="custom-checkbox">
                            <input type="checkbox" id="chkRemember" />
                            <div class="checkbox-visual"></div>
                            <span>Remember me</span>
                        </label>
                        <a href="javascript:void(0)" id="forgotLink" class="forgot-link">Forgot password?</a>
                    </div>

                    <!-- Submit Button -->
                    <button type="button" id="btnLogin" class="btn-login">
                        <span class="btn-text">
                            Sign In
                            <i class="fa-solid fa-arrow-right"></i>
                        </span>
                    </button>
                </div>

                <!-- Footer -->
                <div class="auth-footer">
                    <p>Don't have an account? <a href="Register.aspx">Create one free &rarr;</a></p>
                </div>

                <!-- Security Badge -->
                <div class="security-badge">
                    <i class="fa-solid fa-lock"></i>
                    <span>Secured with 256-bit SSL encryption</span>
                </div>
            </div>

        </div>
    </div>

    <asp:Panel ID="pnlForgotPasswordModal" runat="server" ClientIDMode="Static" CssClass="modal-overlay hidden">
        <div class="modal-card">
            <button type="button" id="closeForgotModal" class="modal-close" aria-label="Close forgot password dialog">
                <i class="fa-solid fa-xmark"></i>
            </button>
            <div class="modal-header">
                <h3>Forgot your password?</h3>
                <p>Enter your registered email or user ID. We will send password recovery instructions to your email.</p>
            </div>
            <div class="input-group">
                <i class="fa-regular fa-user input-group__icon"></i>
                <asp:TextBox ID="txtForgotId" runat="server" ClientIDMode="Static" CssClass="input-group__field" placeholder="Email or User ID" />
                <label for="txtForgotId" class="input-group__label">Email or User ID</label>
            </div>
            <asp:Label ID="lblForgotStatus" runat="server" CssClass="status-message"></asp:Label>
            <asp:Button ID="btnSendReset" runat="server" Text="Confirm & Send Email" CssClass="btn-login" OnClick="btnSendReset_Click" />
        </div>
    </asp:Panel>
</asp:Content>

<asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
<script>
    (function () {
        'use strict';

        // ── Password Toggle ──────────────────────────────────
        const toggleBtn = document.getElementById('btnTogglePass');
        const passInput = document.getElementById('txtPassword');

        if (toggleBtn && passInput) {
            toggleBtn.addEventListener('click', function () {
                const icon = this.querySelector('i');
                if (passInput.type === 'password') {
                    passInput.type = 'text';
                    icon.classList.remove('fa-eye');
                    icon.classList.add('fa-eye-slash');
                } else {
                    passInput.type = 'password';
                    icon.classList.remove('fa-eye-slash');
                    icon.classList.add('fa-eye');
                }
                passInput.focus();
            });
        }

        // ── Forgot password popup ─────────────────────────────
        const forgotLink = document.getElementById('forgotLink');
        const forgotModal = document.getElementById('pnlForgotPasswordModal');
        const closeForgotModal = document.getElementById('closeForgotModal');

        if (forgotLink && forgotModal) {
            forgotLink.addEventListener('click', function (e) {
                e.preventDefault();
                forgotModal.classList.remove('hidden');
            });
        }
        if (closeForgotModal && forgotModal) {
            closeForgotModal.addEventListener('click', function () {
                forgotModal.classList.add('hidden');
            });
        }
        if (forgotModal) {
            forgotModal.addEventListener('click', function (e) {
                if (e.target === forgotModal) {
                    forgotModal.classList.add('hidden');
                }
            });
        }

        // ── Button Loading State ─────────────────────────────
        const loginBtn = document.getElementById('btnLogin');
        if (loginBtn) {
            loginBtn.addEventListener('click', function () {
                const email = document.getElementById('txtEmail');
                const pass = document.getElementById('txtPassword');

                // Simple validation pulse
                let valid = true;

                if (!email.value.trim()) {
                    shakeInput(email.closest('.input-group'));
                    valid = false;
                }
                if (!pass.value.trim()) {
                    shakeInput(pass.closest('.input-group'));
                    valid = false;
                }

                if (valid) {
                    this.classList.add('btn-login--loading');
                    this.disabled = true;

                    // Simulate login (replace with actual postback/ajax)
                    setTimeout(() => {
                        this.classList.remove('btn-login--loading');
                        this.disabled = false;
                    }, 2500);
                }
            });
        }

        function shakeInput(el) {
            el.style.animation = 'none';
            el.offsetHeight; // trigger reflow
            el.style.animation = 'inputShake 0.5s ease';
            const field = el.querySelector('.input-group__field');
            if (field) {
                field.style.borderColor = 'var(--accent)';
                setTimeout(() => {
                    field.style.borderColor = '';
                }, 1500);
            }
        }

        // Inject shake keyframes
        const shakeStyle = document.createElement('style');
        shakeStyle.textContent = `
            @keyframes inputShake {
                0%, 100% { transform: translateX(0); }
                15% { transform: translateX(-6px); }
                30% { transform: translateX(5px); }
                45% { transform: translateX(-4px); }
                60% { transform: translateX(3px); }
                75% { transform: translateX(-2px); }
                90% { transform: translateX(1px); }
            }
        `;
        document.head.appendChild(shakeStyle);

        // ── Ripple effect on social buttons ──────────────────
        document.querySelectorAll('.social-btn').forEach(btn => {
            btn.addEventListener('click', function (e) {
                const ripple = document.createElement('span');
                const rect = this.getBoundingClientRect();
                const size = Math.max(rect.width, rect.height);
                ripple.style.cssText = `
                    position:absolute; border-radius:50%; pointer-events:none;
                    width:${size}px; height:${size}px;
                    left:${e.clientX - rect.left - size / 2}px;
                    top:${e.clientY - rect.top - size / 2}px;
                    background:rgba(108,99,255,0.15);
                    transform:scale(0); animation:rippleOut 0.6s ease forwards;
                `;
                this.style.position = 'relative';
                this.style.overflow = 'hidden';
                this.appendChild(ripple);
                setTimeout(() => ripple.remove(), 650);
            });
        });

        const rippleStyle = document.createElement('style');
        rippleStyle.textContent = `
            @keyframes rippleOut {
                to { transform: scale(2.5); opacity: 0; }
            }
        `;
        document.head.appendChild(rippleStyle);

        // ── Keyboard: Enter to submit ────────────────────────
        document.querySelectorAll('.input-group__field').forEach(field => {
            field.addEventListener('keydown', function (e) {
                if (e.key === 'Enter') {
                    e.preventDefault();
                    loginBtn && loginBtn.click();
                }
            });
        });

    })();
</script>
</asp:Content>
