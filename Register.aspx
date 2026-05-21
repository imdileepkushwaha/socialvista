<%@ Page Title="Create Account - SocialVista" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="socialvista.Register" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">

</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Background Effects -->
    <div class="auth-bg-orb auth-bg-orb--1"></div>
    <div class="auth-bg-orb auth-bg-orb--2"></div>
    <div class="auth-bg-orb auth-bg-orb--3"></div>
    <div class="auth-bg-orb auth-bg-orb--4"></div>
    <div class="auth-grid-overlay"></div>
    <canvas id="registerParticles"></canvas>

    <!-- Auth Wrapper -->
    <div class="auth-wrapper register-page">
        <div class="auth-card">

            <!-- ══ Left Branding Panel ══ -->
            <div class="auth-brand">
                <!-- Animated dots -->
                <div class="brand-dots">
                    <span class="brand-dot"></span>
                    <span class="brand-dot"></span>
                    <span class="brand-dot"></span>
                    <span class="brand-dot"></span>
                    <span class="brand-dot"></span>
                    <span class="brand-dot"></span>
                    <span class="brand-dot"></span>
                    <span class="brand-dot"></span>
                </div>
                <!-- Mesh orbs -->
                <div class="brand-orb brand-orb--1"></div>
                <div class="brand-orb brand-orb--2"></div>
                <div class="brand-orb brand-orb--3"></div>

                <div class="brand-content">
                    <div class="brand-logo">SocialVista</div>
                    <div class="brand-tagline">Start Your Trading Journey</div>

                    <!-- 3-Step Process -->
                    <div class="steps-process">
                        <!-- Step 1 -->
                        <div class="step-item" data-aos="fade-right" data-aos-delay="300">
                            <div class="step-circle">1</div>
                            <div class="step-info">
                                <h4>Create Account</h4>
                                <p>Fill in your details below</p>
                            </div>
                            <div class="step-connector">
                                <div class="step-connector-line"></div>
                            </div>
                        </div>
                        <!-- Step 2 -->
                        <div class="step-item" data-aos="fade-right" data-aos-delay="450">
                            <div class="step-circle">2</div>
                            <div class="step-info">
                                <h4>Verify Identity</h4>
                                <p>Quick & secure verification</p>
                            </div>
                            <div class="step-connector">
                                <div class="step-connector-line"></div>
                            </div>
                        </div>
                        <!-- Step 3 -->
                        <div class="step-item" data-aos="fade-right" data-aos-delay="600">
                            <div class="step-circle">3</div>
                            <div class="step-info">
                                <h4>Start Trading</h4>
                                <p>Access global markets instantly</p>
                            </div>
                        </div>
                    </div>

                    <!-- Trust Badges -->
                    <div class="trust-badges">
                        <div class="trust-badge">
                            <i class="fas fa-shield-halved"></i>
                            <span>SSL Secured</span>
                        </div>
                        <div class="trust-badge">
                            <i class="fas fa-lock"></i>
                            <span>256-bit Encryption</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- ══ Right Form Panel ══ -->
            <div class="auth-form-panel">
                <!-- Mobile logo (shown only on small screens) -->
                <div class="mobile-brand-logo">
                    <span>SocialVista</span>
                </div>

                <div class="auth-form-header">
                    <h1>Create Account</h1>
                    <p>Join thousands of traders worldwide</p>
                </div>

               
                <!-- Registration Form -->
                <div id="registerForm">
                    <!-- Sponsor ID & Sponsor Name -->
                    <div class="form-row">
                        <div class="form-group" data-aos="fade-up" data-aos-delay="100">
                            <input type="text" class="form-group__input" id="txtSponsorId" placeholder="Sponsor ID" autocomplete="off" />
                            <i class="fas fa-id-badge form-group__icon"></i>
                            <div class="form-group__glow"></div>
                        </div>
                        <div class="form-group" data-aos="fade-up" data-aos-delay="120">
                            <input type="text" class="form-group__input" id="txtSponsorName" placeholder="Sponsor Name" autocomplete="off" readonly disabled />
                            <i class="fas fa-user-check form-group__icon"></i>
                            <div class="form-group__glow"></div>
                        </div>
                    </div>

                    <!-- Full Name -->
                    <div class="form-group" data-aos="fade-up" data-aos-delay="140">
                        <input type="text" class="form-group__input" id="txtFullName" placeholder="Full Name" autocomplete="name" required />
                        <i class="fas fa-user form-group__icon"></i>
                        <div class="form-group__glow"></div>
                    </div>

                    <!-- Email -->
                    <div class="form-group" data-aos="fade-up" data-aos-delay="170">
                        <input type="email" class="form-group__input" id="txtEmail" placeholder="Email Address" autocomplete="email" required />
                        <i class="fas fa-envelope form-group__icon"></i>
                        <div class="form-group__glow"></div>
                    </div>

                    <!-- Phone & Country Row -->
                    <div class="form-row">
                        <div class="form-group" data-aos="fade-up" data-aos-delay="190">
                            <input type="tel" class="form-group__input" id="txtPhone" placeholder="Phone Number" autocomplete="tel" />
                            <i class="fas fa-phone form-group__icon"></i>
                            <div class="form-group__glow"></div>
                        </div>
                        <div class="form-group" data-aos="fade-up" data-aos-delay="210">
                            <select id="ddlCountry" class="form-group__input">
                                <option value="">Country</option>
                                <option value="IN">India</option>
                                <option value="US">United States</option>
                                <option value="GB">United Kingdom</option>
                                <option value="CA">Canada</option>
                                <option value="AU">Australia</option>
                                <option value="SG">Singapore</option>
                                <option value="AE">United Arab Emirates</option>
                                <option value="NZ">New Zealand</option>
                            </select>
                            <i class="fas fa-globe form-group__icon"></i>
                            <div class="form-group__glow"></div>
                        </div>
                    </div>

                    <!-- Password Row -->
                    <div class="form-row">
                        <div class="form-group form-group--password" data-aos="fade-up" data-aos-delay="230">
                            <input type="password" class="form-group__input" id="txtPassword" placeholder="Create Password" autocomplete="new-password" required />
                            <i class="fas fa-lock form-group__icon"></i>
                            <button type="button" class="password-toggle" onclick="togglePassword('txtPassword', this)">
                                <i class="fas fa-eye"></i>
                            </button>
                            <div class="form-group__glow"></div>
                        </div>
                        <div class="form-group form-group--password" data-aos="fade-up" data-aos-delay="250">
                            <input type="password" class="form-group__input" id="txtConfirmPassword" placeholder="Confirm Password" autocomplete="new-password" required />
                            <i class="fas fa-shield-halved form-group__icon"></i>
                            <button type="button" class="password-toggle" onclick="togglePassword('txtConfirmPassword', this)">
                                <i class="fas fa-eye"></i>
                            </button>
                            <div class="form-group__glow"></div>
                        </div>
                    </div>

                    <!-- Password Strength Meter -->
                    <div class="password-strength" data-aos="fade-up" data-aos-delay="270">
                        <div class="strength-bar-track">
                            <div class="strength-bar-fill" id="strengthBar"></div>
                        </div>
                        <div class="strength-label" id="strengthLabel"></div>
                    </div>

                    <!-- Terms Checkbox -->
                    <div class="terms-group" data-aos="fade-up" data-aos-delay="350">
                        <label class="terms-checkbox">
                            <input type="checkbox" id="chkTerms" />
                            <span class="checkmark"></span>
                        </label>
                        <div class="terms-text">
                            I agree to the <a href="#">Terms of Service</a> and <a href="#">Privacy Policy</a>, including the processing of my personal data.
                        </div>
                    </div>

                    <!-- Submit Button -->
                    <button type="button" class="auth-submit-btn" id="btnRegister" data-aos="fade-up" data-aos-delay="400" onclick="handleRegister()">
                        <span class="btn-text">
                            <i class="fas fa-rocket"></i>
                            Create My Account
                        </span>
                    </button>
                </div>

                <!-- Footer Link -->
                <div class="auth-footer-link" data-aos="fade-up" data-aos-delay="450">
                    Already have an account? <a href="Login.aspx">Sign in <i class="fas fa-arrow-right"></i></a>
                </div>
            </div>

        </div>
    </div>

</asp:Content>

<asp:Content ID="ScriptsContent" ContentPlaceHolderID="ScriptsContent" runat="server">
<script>
    // ══════════════════════════════════════════════
    //  REGISTER PAGE — INTERACTIVE JS
    // ══════════════════════════════════════════════

    // ─── Password Visibility Toggle ───
    function togglePassword(inputId, btn) {
        const input = document.getElementById(inputId);
        const icon = btn.querySelector('i');
        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            input.type = 'password';
            icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
    }

    // ─── Sponsor Lookup ───
    (function () {
        const sponsorLookup = {
            'USTO': 'Usto',
            'SP100': 'Usto',
            'SP200': 'Usto'
        };

        const sponsorId = document.getElementById('txtSponsorId');
        const sponsorName = document.getElementById('txtSponsorName');

        if (sponsorId && sponsorName) {
            sponsorId.addEventListener('input', function () {
                const value = this.value.trim().toUpperCase();
                if (value && sponsorLookup[value]) {
                    sponsorName.value = sponsorLookup[value];
                    sponsorName.disabled = true;
                } else {
                    sponsorName.value = '';
                    sponsorName.disabled = false;
                }
            });
        }
    })();

    // ─── Real-Time Password Strength Checker ───
    (function () {
        const pwInput = document.getElementById('txtPassword');
        const bar = document.getElementById('strengthBar');
        const label = document.getElementById('strengthLabel');

        if (!pwInput || !bar || !label) return;

        pwInput.addEventListener('input', function () {
            const val = this.value;
            let score = 0;
            let feedback = [];

            if (val.length === 0) {
                bar.style.width = '0%';
                bar.style.background = 'var(--accent)';
                label.innerHTML = '';
                return;
            }

            // Length checks
            if (val.length >= 6) score++;
            if (val.length >= 10) score++;
            if (val.length >= 14) score++;

            // Complexity checks
            if (/[a-z]/.test(val)) score++;
            if (/[A-Z]/.test(val)) score++;
            if (/[0-9]/.test(val)) score++;
            if (/[^a-zA-Z0-9]/.test(val)) score += 2;

            // Variety bonus
            const charTypes = [/[a-z]/, /[A-Z]/, /[0-9]/, /[^a-zA-Z0-9]/].filter(r => r.test(val)).length;
            if (charTypes >= 3) score++;
            if (charTypes === 4) score++;

            // Map score to levels
            let width, color, text, icon;
            if (score <= 2) {
                width = 20; color = '#ef4444'; text = 'Weak'; icon = 'fa-circle-xmark';
            } else if (score <= 4) {
                width = 40; color = '#f97316'; text = 'Fair'; icon = 'fa-circle-exclamation';
            } else if (score <= 6) {
                width = 60; color = '#eab308'; text = 'Good'; icon = 'fa-circle-minus';
            } else if (score <= 8) {
                width = 80; color = '#22c55e'; text = 'Strong'; icon = 'fa-circle-check';
            } else {
                width = 100; color = '#06b6d4'; text = 'Excellent'; icon = 'fa-shield-halved';
            }

            bar.style.width = width + '%';
            bar.style.background = `linear-gradient(90deg, ${color}, ${color}dd)`;
            label.innerHTML = `<i class="fas ${icon}" style="color:${color}"></i> <span style="color:${color}">${text}</span>`;
        });
    })();

    // ─── Confirm Password Match Indicator ───
    (function () {
        const confirmInput = document.getElementById('txtConfirmPassword');
        const pwInput = document.getElementById('txtPassword');
        if (!confirmInput || !pwInput) return;

        confirmInput.addEventListener('input', function () {
            const icon = this.parentElement.querySelector('.form-group__icon');
            if (this.value.length === 0) {
                this.style.borderColor = '';
                icon.style.color = '';
                return;
            }
            if (this.value === pwInput.value) {
                this.style.borderColor = '#22c55e';
                icon.style.color = '#22c55e';
            } else {
                this.style.borderColor = 'var(--accent)';
                icon.style.color = 'var(--accent)';
            }
        });
    })();

    // ─── Handle Register ───
    function handleRegister() {
        const name = document.getElementById('txtFullName').value.trim();
        const email = document.getElementById('txtEmail').value.trim();
        const pw = document.getElementById('txtPassword').value;
        const cpw = document.getElementById('txtConfirmPassword').value;
        const terms = document.getElementById('chkTerms').checked;

        // Basic validation with visual feedback
        let valid = true;
        const fields = [
            { id: 'txtFullName', val: name },
            { id: 'txtEmail', val: email },
            { id: 'txtPassword', val: pw },
            { id: 'txtConfirmPassword', val: cpw }
        ];

        fields.forEach(f => {
            const el = document.getElementById(f.id);
            if (!f.val) {
                el.style.borderColor = 'var(--accent)';
                el.style.animation = 'inputShake 0.5s ease';
                setTimeout(() => { el.style.animation = ''; }, 500);
                valid = false;
            } else {
                el.style.borderColor = '';
            }
        });

        if (pw !== cpw) {
            const cpwEl = document.getElementById('txtConfirmPassword');
            cpwEl.style.borderColor = 'var(--accent)';
            cpwEl.style.animation = 'inputShake 0.5s ease';
            setTimeout(() => { cpwEl.style.animation = ''; }, 500);
            valid = false;
        }

        if (!terms) {
            const chkBox = document.querySelector('.terms-checkbox .checkmark');
            chkBox.style.borderColor = 'var(--accent)';
            chkBox.style.animation = 'inputShake 0.5s ease';
            setTimeout(() => { chkBox.style.animation = ''; chkBox.style.borderColor = ''; }, 800);
            valid = false;
        }

        if (!valid) return;

        // Button loading state
        const btn = document.getElementById('btnRegister');
        const originalText = btn.innerHTML;
        btn.innerHTML = '<span class="btn-text"><i class="fas fa-spinner fa-spin"></i> Creating Account...</span>';
        btn.style.pointerEvents = 'none';
        btn.style.opacity = '0.8';

        setTimeout(() => {
            btn.innerHTML = '<span class="btn-text"><i class="fas fa-check-circle"></i> Account Created!</span>';
            btn.style.background = 'linear-gradient(135deg, #22c55e, #16a34a)';
            setTimeout(() => {
                btn.innerHTML = originalText;
                btn.style.pointerEvents = '';
                btn.style.opacity = '';
                btn.style.background = '';
            }, 2500);
        }, 2000);
    }

    // ─── Floating Particles Canvas ───
    (function () {
        const canvas = document.getElementById('registerParticles');
        if (!canvas) return;
        const ctx = canvas.getContext('2d');
        let particles = [];
        const PARTICLE_COUNT = 40;

        function resize() {
            canvas.width = window.innerWidth;
            canvas.height = window.innerHeight;
        }
        resize();
        window.addEventListener('resize', resize);

        class Particle {
            constructor() { this.reset(); }
            reset() {
                this.x = Math.random() * canvas.width;
                this.y = Math.random() * canvas.height;
                this.size = Math.random() * 2 + 0.5;
                this.speedX = (Math.random() - 0.5) * 0.4;
                this.speedY = (Math.random() - 0.5) * 0.4;
                this.opacity = Math.random() * 0.3 + 0.05;
                this.color = ['108,99,255', '0,212,255', '139,92,246'][Math.floor(Math.random() * 3)];
            }
            update() {
                this.x += this.speedX;
                this.y += this.speedY;
                if (this.x < 0 || this.x > canvas.width) this.speedX *= -1;
                if (this.y < 0 || this.y > canvas.height) this.speedY *= -1;
            }
            draw() {
                ctx.beginPath();
                ctx.arc(this.x, this.y, this.size, 0, Math.PI * 2);
                ctx.fillStyle = `rgba(${this.color}, ${this.opacity})`;
                ctx.fill();
            }
        }

        for (let i = 0; i < PARTICLE_COUNT; i++) {
            particles.push(new Particle());
        }

        function connectParticles() {
            for (let i = 0; i < particles.length; i++) {
                for (let j = i + 1; j < particles.length; j++) {
                    const dx = particles[i].x - particles[j].x;
                    const dy = particles[i].y - particles[j].y;
                    const dist = Math.sqrt(dx * dx + dy * dy);
                    if (dist < 150) {
                        ctx.beginPath();
                        ctx.moveTo(particles[i].x, particles[i].y);
                        ctx.lineTo(particles[j].x, particles[j].y);
                        ctx.strokeStyle = `rgba(108,99,255,${0.04 * (1 - dist / 150)})`;
                        ctx.lineWidth = 0.5;
                        ctx.stroke();
                    }
                }
            }
        }

        function animate() {
            ctx.clearRect(0, 0, canvas.width, canvas.height);
            particles.forEach(p => { p.update(); p.draw(); });
            connectParticles();
            requestAnimationFrame(animate);
        }
        animate();
    })();

    // ─── Input Shake Animation (injected keyframe) ───
    (function () {
        const style = document.createElement('style');
        style.textContent = `
            @keyframes inputShake {
                0%, 100% { transform: translateX(0); }
                20% { transform: translateX(-6px); }
                40% { transform: translateX(6px); }
                60% { transform: translateX(-4px); }
                80% { transform: translateX(4px); }
            }
        `;
        document.head.appendChild(style);
    })();
</script>
</asp:Content>
