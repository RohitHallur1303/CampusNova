<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration | CampusCare</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb;
            --primary-dark: #1d4ed8;
            --indigo: #4f46e5;
            --cyan: #06b6d4;
            --emerald: #10b981;
            --amber: #f59e0b;
            --navy: #0b132b;
            --text: #17233e;
            --muted: #64748b;
            --bg: #f1f5f9;
            --border: #e2e8f0;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'DM Sans', sans-serif;
            background:
                radial-gradient(circle at 12% 15%, rgba(37, 99, 235, 0.1), transparent 40%),
                radial-gradient(circle at 88% 85%, rgba(6, 182, 212, 0.12), transparent 42%),
                var(--bg);
            color: var(--text);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        a {
            text-decoration: none;
        }

        /* ================= TOP BAR ================= */
        .top-bar {
            padding: 22px 8%;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .logo {
            display: inline-flex;
            align-items: center;
            gap: 11px;
            color: var(--navy);
            font-family: 'Outfit', sans-serif;
            font-size: 24px;
            font-weight: 800;
            letter-spacing: -0.7px;
        }

        .logo span {
            background: linear-gradient(135deg, var(--primary), var(--cyan));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .logo-icon {
            width: 40px;
            height: 40px;
            display: grid;
            place-items: center;
            color: white;
            border-radius: 12px;
            background: linear-gradient(135deg, #2563eb, #06b6d4);
            box-shadow: 0 8px 18px rgba(37, 99, 235, 0.25);
        }

        .home-link {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            font-size: 13.5px;
            font-weight: 700;
            color: var(--muted);
            padding: 9px 15px;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.85);
            border: 1px solid var(--border);
            transition: all 0.2s ease;
        }

        .home-link:hover {
            color: var(--primary);
            border-color: #bfdbfe;
            background: white;
        }

        /* ================= AUTH WRAPPER ================= */
        .auth-wrapper {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px 20px 50px;
        }

        .auth-card {
            width: 100%;
            max-width: 960px;
            background: white;
            border-radius: 26px;
            overflow: hidden;
            display: grid;
            grid-template-columns: 1fr 1.05fr;
            box-shadow: 0 25px 60px rgba(15, 23, 42, 0.1);
            border: 1px solid rgba(226, 232, 240, 0.9);
        }

        /* ================= LEFT BRAND PANEL ================= */
        .brand-panel {
            padding: 48px 42px;
            color: white;
            background:
                radial-gradient(circle at 85% 15%, rgba(34, 211, 238, 0.28), transparent 42%),
                radial-gradient(circle at 10% 90%, rgba(79, 70, 229, 0.38), transparent 48%),
                linear-gradient(145deg, #091126 0%, #12244c 55%, #163b78 100%);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
            overflow: hidden;
        }

        .brand-panel::after {
            content: "";
            position: absolute;
            inset: 0;
            background-image:
                linear-gradient(rgba(255, 255, 255, 0.03) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255, 255, 255, 0.03) 1px, transparent 1px);
            background-size: 32px 32px;
            pointer-events: none;
        }

        .panel-top {
            position: relative;
            z-index: 2;
        }

        .pill {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 6px 14px;
            border-radius: 30px;
            background: rgba(255, 255, 255, 0.09);
            border: 1px solid rgba(186, 230, 253, 0.22);
            color: #bae6fd;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1.2px;
            text-transform: uppercase;
            margin-bottom: 24px;
        }

        .pill-dot {
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: #34d399;
            box-shadow: 0 0 10px #34d399;
        }

        .brand-panel h1 {
            font-family: 'Outfit', sans-serif;
            font-size: 34px;
            line-height: 1.15;
            font-weight: 800;
            letter-spacing: -0.8px;
            margin-bottom: 14px;
        }

        .brand-panel h1 span {
            background: linear-gradient(90deg, #60a5fa, #22d3ee);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .brand-panel p {
            color: #cbd5e1;
            font-size: 14.5px;
            line-height: 1.75;
        }

        .highlights {
            position: relative;
            z-index: 2;
            display: flex;
            flex-direction: column;
            gap: 14px;
            margin-top: 36px;
        }

        .highlight-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 14px;
            border-radius: 14px;
            background: rgba(255, 255, 255, 0.07);
            border: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 13px;
            color: #e2e8f0;
            font-weight: 500;
        }

        .highlight-icon {
            width: 32px;
            height: 32px;
            border-radius: 9px;
            background: rgba(34, 211, 238, 0.16);
            color: #67e8f9;
            display: grid;
            place-items: center;
            flex-shrink: 0;
        }

        /* ================= RIGHT FORM PANEL ================= */
        .form-panel {
            padding: 44px 44px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .form-header {
            margin-bottom: 24px;
        }

        .form-header h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 28px;
            font-weight: 800;
            color: var(--navy);
            letter-spacing: -0.6px;
            margin-bottom: 6px;
        }

        .form-header p {
            color: var(--muted);
            font-size: 14.5px;
        }

        .error {
            display: flex;
            align-items: center;
            gap: 10px;
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #dc2626;
            padding: 12px 15px;
            border-radius: 12px;
            font-size: 13.5px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .field {
            margin-bottom: 17px;
        }

        .field label {
            display: block;
            font-size: 13px;
            font-weight: 700;
            color: #334155;
            margin-bottom: 7px;
        }

        .input-group {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            pointer-events: none;
            transition: color 0.2s;
        }

        input {
            width: 100%;
            padding: 13px 42px 13px 42px;
            border: 1.5px solid var(--border);
            border-radius: 12px;
            background: #f8fafc;
            color: var(--navy);
            font-family: 'DM Sans', sans-serif;
            font-size: 14.5px;
            outline: none;
            transition: all 0.2s ease;
        }

        input:hover {
            border-color: #cbd5e1;
        }

        input:focus {
            background: white;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.12);
        }

        .input-group:focus-within .input-icon {
            color: var(--primary);
        }

        .toggle-pw {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #94a3b8;
            cursor: pointer;
            padding: 4px;
            display: grid;
            place-items: center;
            transition: color 0.2s;
        }

        .toggle-pw:hover {
            color: var(--primary);
        }

        /* Password Strength Bar */
        .pw-meta {
            margin-top: 8px;
        }

        .strength-bars {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 6px;
            margin-bottom: 6px;
        }

        .bar {
            height: 4px;
            border-radius: 4px;
            background: #e2e8f0;
            transition: background 0.25s ease;
        }

        .pw-hint {
            font-size: 12px;
            color: var(--muted);
            display: flex;
            justify-content: space-between;
        }

        .submit-btn {
            width: 100%;
            margin-top: 10px;
            padding: 14px 20px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 9px;
            background: linear-gradient(135deg, #3b82f6, #2563eb 65%, #0284c7);
            color: white;
            border: none;
            border-radius: 12px;
            font-family: 'DM Sans', sans-serif;
            font-size: 15px;
            font-weight: 800;
            cursor: pointer;
            box-shadow: 0 10px 24px rgba(37, 99, 235, 0.28);
            transition: all 0.25s ease;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 14px 30px rgba(37, 99, 235, 0.38);
        }

        .divider {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 22px 0 18px;
            color: #94a3b8;
            font-size: 12px;
            font-weight: 600;
        }

        .divider::before,
        .divider::after {
            content: "";
            flex: 1;
            height: 1px;
            background: var(--border);
        }

        .link {
            text-align: center;
            font-size: 14px;
            color: var(--muted);
        }

        .link a {
            color: var(--primary);
            font-weight: 700;
            margin-left: 4px;
        }

        .link a:hover {
            text-decoration: underline;
        }

        /* ================= RESPONSIVE ================= */
        @media (max-width: 840px) {
            .auth-card {
                grid-template-columns: 1fr;
                max-width: 470px;
            }

            .brand-panel {
                padding: 34px 30px;
            }

            .highlights {
                display: none;
            }

            .form-panel {
                padding: 36px 30px;
            }
        }

        @media (max-width: 480px) {
            .top-bar {
                padding: 18px 5%;
            }

            .logo {
                font-size: 21px;
            }

            .brand-panel h1 {
                font-size: 28px;
            }

            .form-panel {
                padding: 30px 22px;
            }
        }
    </style>
</head>

<body>

<!-- TOP BAR -->
<div class="top-bar">
    <a href="${pageContext.request.contextPath}/" class="logo">
        <div class="logo-icon">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <path d="M12 2L14.8 9.2L22 12L14.8 14.8L12 22L9.2 14.8L2 12L9.2 9.2L12 2Z"/>
            </svg>
        </div>
        Campus<span>Care</span>
    </a>

    <a href="${pageContext.request.contextPath}/" class="home-link">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
            <line x1="19" y1="12" x2="5" y2="12"/>
            <polyline points="12 19 5 12 12 5"/>
        </svg>
        Home
    </a>
</div>

<!-- MAIN REGISTRATION CARD -->
<div class="auth-wrapper">
    <div class="auth-card">

        <!-- LEFT PANEL -->
        <div class="brand-panel">
            <div class="panel-top">
                <div class="pill">
                    <span class="pill-dot"></span>
                    New Student Onboarding
                </div>
                <h1>Join <span>CampusCare</span> Today.</h1>
                <p>
                    Create your student account in under a minute to report campus issues, track resolution progress, and keep your campus thriving.
                </p>
            </div>

            <div class="highlights">
                <div class="highlight-item">
                    <div class="highlight-icon">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
                            <polyline points="22 4 12 14.01 9 11.01"/>
                        </svg>
                    </div>
                    <span>Direct communication with campus maintenance teams</span>
                </div>

                <div class="highlight-item">
                    <div class="highlight-icon">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round">
                            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                            <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                        </svg>
                    </div>
                    <span>Dedicated complaint IDs for transparent status tracking</span>
                </div>
            </div>
        </div>

        <!-- RIGHT PANEL -->
        <div class="form-panel">
            <div class="form-header">
                <h2>Create Account</h2>
                <p>Register to start using CampusCare</p>
            </div>

            <% if (request.getAttribute("error") != null) { %>
                <div class="error">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"/>
                        <line x1="12" y1="8" x2="12" y2="12"/>
                        <line x1="12" y1="16" x2="12.01" y2="16"/>
                    </svg>
                    <span><%= request.getAttribute("error") %></span>
                </div>
            <% } %>

            <form action="register" method="post">

                <div class="field">
                    <label for="name">Full Name</label>
                    <div class="input-group">
                        <span class="input-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                                <circle cx="12" cy="7" r="4"/>
                            </svg>
                        </span>
                        <input type="text" id="name" name="name" placeholder="Enter your full name" required>
                    </div>
                </div>

                <div class="field">
                    <label for="email">Email Address</label>
                    <div class="input-group">
                        <span class="input-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <rect x="2" y="4" width="20" height="16" rx="2"/>
                                <path d="m22 7-8.97 5.7a1.94 1.94 0 0 1-2.06 0L2 7"/>
                            </svg>
                        </span>
                        <input type="email" id="email" name="email" placeholder="student@campus.edu" required>
                    </div>
                </div>

                <div class="field">
                    <label for="password">Password</label>
                    <div class="input-group">
                        <span class="input-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                                <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                            </svg>
                        </span>
                        <input type="password" id="password" name="password" placeholder="Minimum 8 characters" required minlength="8" oninput="checkStrength(this.value)">
                        <button type="button" class="toggle-pw" aria-label="Toggle password visibility" onclick="togglePassword()">
                            <svg id="eyeIcon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                <circle cx="12" cy="12" r="3"/>
                            </svg>
                        </button>
                    </div>

                    <div class="pw-meta">
                        <div class="strength-bars">
                            <div class="bar" id="bar1"></div>
                            <div class="bar" id="bar2"></div>
                            <div class="bar" id="bar3"></div>
                            <div class="bar" id="bar4"></div>
                        </div>
                        <div class="pw-hint">
                            <span>Use at least 8 characters</span>
                            <span id="strengthText"></span>
                        </div>
                    </div>
                </div>

                <button type="submit" class="submit-btn">
                    Create Account
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="5" y1="12" x2="19" y2="12"/>
                        <polyline points="12 5 19 12 12 19"/>
                    </svg>
                </button>

            </form>

            <div class="divider">OR</div>

            <div class="link">
                Already registered? <a href="login">Login</a>
            </div>
        </div>

    </div>
</div>

<script>
    function togglePassword() {
        const input = document.getElementById("password");
        const icon = document.getElementById("eyeIcon");
        if (input.type === "password") {
            input.type = "text";
            icon.innerHTML = '<path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"/><line x1="1" y1="1" x2="23" y2="23"/>';
        } else {
            input.type = "password";
            icon.innerHTML = '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>';
        }
    }

    function checkStrength(pw) {
        const bars = [
            document.getElementById("bar1"),
            document.getElementById("bar2"),
            document.getElementById("bar3"),
            document.getElementById("bar4")
        ];
        const label = document.getElementById("strengthText");

        bars.forEach(b => b.style.background = "#e2e8f0");
        if (!pw) {
            label.textContent = "";
            return;
        }

        let score = 0;
        if (pw.length >= 8) score++;
        if (/[A-Z]/.test(pw) && /[a-z]/.test(pw)) score++;
        if (/\d/.test(pw)) score++;
        if (/[^A-Za-z0-9]/.test(pw)) score++;

        const colors = ["#ef4444", "#f59e0b", "#06b6d4", "#10b981"];
        const labels = ["Weak", "Fair", "Good", "Strong"];

        const idx = Math.max(0, score - 1);
        for (let i = 0; i <= idx; i++) {
            bars[i].style.background = colors[idx];
        }
        label.textContent = labels[idx];
        label.style.color = colors[idx];
        label.style.fontWeight = "700";
    }
</script>

</body>
</html>