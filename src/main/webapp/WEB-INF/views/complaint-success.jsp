<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Submitted | CampusCare</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,400..700;1,9..40,400..700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --primary: #2563eb;
            --primary-hover: #1d4ed8;
            --accent: #06b6d4;
            --success: #10b981;
            --success-dark: #059669;
            --dark: #0f172a;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --bg-light: #f1f5f9;
            --border-light: #e2e8f0;
        }

        body {
            min-height: 100vh;
            background:
                radial-gradient(circle at 15% 15%, rgba(37, 99, 235, 0.08), transparent 40%),
                radial-gradient(circle at 85% 85%, rgba(16, 185, 129, 0.08), transparent 40%),
                var(--bg-light);
            display: flex;
            flex-direction: column;
            color: var(--text-main);
            font-family: 'DM Sans', sans-serif;
        }

        a {
            text-decoration: none;
        }

        /* ================= NAVIGATION ================= */
        nav {
            height: 78px;
            background: rgba(255, 255, 255, 0.9);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 8%;
            border-bottom: 1px solid var(--border-light);
            position: sticky;
            top: 0;
            z-index: 100;
            backdrop-filter: blur(14px);
            -webkit-backdrop-filter: blur(14px);
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 11px;
            font-family: 'Outfit', sans-serif;
            font-size: 24px;
            font-weight: 800;
            color: var(--dark);
            letter-spacing: -0.5px;
        }

        .logo-icon {
            width: 38px;
            height: 38px;
            border-radius: 11px;
            background: linear-gradient(135deg, var(--primary), var(--accent));
            display: grid;
            place-items: center;
            color: white;
            box-shadow: 0 6px 16px rgba(37, 99, 235, 0.25);
        }

        .logo span {
            color: var(--primary);
        }

        .nav-home {
            font-size: 14px;
            font-weight: 600;
            color: var(--text-muted);
            padding: 8px 14px;
            border-radius: 9px;
            border: 1px solid var(--border-light);
            background: #f8fafc;
            transition: all 0.2s ease;
        }

        .nav-home:hover {
            color: var(--primary);
            border-color: #bfdbfe;
            background: #eff6ff;
        }

        /* ================= MAIN CARD ================= */
        .main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 48px 20px;
        }

        .success-card {
            background: white;
            width: 100%;
            max-width: 560px;
            padding: 46px 42px;
            border-radius: 24px;
            text-align: center;
            box-shadow: 0 22px 55px rgba(15, 23, 42, 0.08);
            border: 1px solid var(--border-light);
            animation: cardEnter 0.45s cubic-bezier(0.16, 1, 0.3, 1) both;
        }

        @keyframes cardEnter {
            from {
                opacity: 0;
                transform: translateY(18px) scale(0.98);
            }
            to {
                opacity: 1;
                transform: translateY(0) scale(1);
            }
        }

        /* ================= ANIMATED GREEN CHECKMARK ================= */
        .tick-wrapper {
            position: relative;
            width: 88px;
            height: 88px;
            margin: 0 auto 26px;
            display: grid;
            place-items: center;
        }

        .tick-ring {
            position: absolute;
            inset: 0;
            border-radius: 50%;
            background: rgba(16, 185, 129, 0.16);
            animation: ringPulse 2.2s infinite ease-out;
        }

        @keyframes ringPulse {
            0% {
                transform: scale(0.92);
                opacity: 0.75;
            }
            70% {
                transform: scale(1.28);
                opacity: 0;
            }
            100% {
                transform: scale(1.28);
                opacity: 0;
            }
        }

        .checkmark-svg {
            width: 84px;
            height: 84px;
            border-radius: 50%;
            display: block;
            stroke-width: 3;
            stroke: var(--success-dark);
            stroke-miterlimit: 10;
            background: #ecfdf5;
            box-shadow: 0 10px 24px rgba(16, 185, 129, 0.22);
            position: relative;
            z-index: 2;
            animation: circlePop 0.45s cubic-bezier(0.22, 1, 0.36, 1) forwards;
        }

        .checkmark-circle {
            stroke-dasharray: 166;
            stroke-dashoffset: 166;
            stroke-width: 2.5;
            stroke: var(--success);
            fill: none;
            animation: strokeDraw 0.55s cubic-bezier(0.65, 0, 0.45, 1) 0.1s forwards;
        }

        .checkmark-check {
            transform-origin: 50% 50%;
            stroke-dasharray: 48;
            stroke-dashoffset: 48;
            stroke-width: 3.5;
            stroke: var(--success-dark);
            animation: strokeDraw 0.38s cubic-bezier(0.65, 0, 0.45, 1) 0.45s forwards,
                       tickFloat 2.8s ease-in-out 0.9s infinite;
        }

        @keyframes circlePop {
            0% { transform: scale(0.6); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }

        @keyframes strokeDraw {
            100% { stroke-dashoffset: 0; }
        }

        @keyframes tickFloat {
            0%, 100% { transform: translateY(0) scale(1); }
            50% { transform: translateY(-2px) scale(1.04); }
        }

        h1 {
            font-family: 'Outfit', sans-serif;
            font-size: 29px;
            font-weight: 800;
            letter-spacing: -0.6px;
            color: var(--dark);
            margin-bottom: 10px;
        }

        .subtitle {
            color: var(--text-muted);
            line-height: 1.7;
            font-size: 15px;
            max-width: 440px;
            margin: 0 auto;
        }

        /* ================= COMPLAINT ID BOX ================= */
        .id-box {
            background: linear-gradient(180deg, #f8faff 0%, #eff6ff 100%);
            border: 1.5px dashed #93c5fd;
            border-radius: 16px;
            padding: 24px 20px;
            margin: 28px 0;
        }

        .id-label {
            color: var(--text-muted);
            font-size: 11.5px;
            font-weight: 800;
            letter-spacing: 1.2px;
            text-transform: uppercase;
            margin-bottom: 8px;
        }

        .complaint-id {
            color: var(--primary);
            font-family: 'Outfit', sans-serif;
            font-size: 38px;
            font-weight: 800;
            letter-spacing: -0.5px;
        }

        .id-note {
            color: var(--text-muted);
            font-size: 13px;
            margin-top: 8px;
        }

        /* ================= ACTION BUTTONS ================= */
        .buttons {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 14px 20px;
            border-radius: 12px;
            font-weight: 700;
            font-size: 14.5px;
            transition: all 0.2s ease;
        }

        .primary {
            background: var(--primary);
            color: white;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.25);
        }

        .primary:hover {
            background: var(--primary-hover);
            transform: translateY(-2px);
            box-shadow: 0 12px 24px rgba(37, 99, 235, 0.35);
        }

        .secondary {
            background: #f1f5f9;
            color: #334155;
            border: 1px solid var(--border-light);
        }

        .secondary:hover {
            background: #e2e8f0;
            color: var(--dark);
        }

        /* ================= FOOTER ================= */
        footer {
            text-align: center;
            padding: 24px 20px;
            color: var(--text-muted);
            font-size: 13px;
            border-top: 1px solid var(--border-light);
            background: white;
        }

        @media (max-width: 520px) {
            nav {
                padding: 0 5%;
                height: 72px;
            }

            .success-card {
                padding: 34px 22px;
                border-radius: 20px;
            }

            h1 {
                font-size: 24px;
            }

            .complaint-id {
                font-size: 32px;
            }
        }
    </style>
</head>

<body>

<!-- NAVIGATION -->
<nav>
    <a href="../" class="logo">
        <div class="logo-icon">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2L14.8 9.2L22 12L14.8 14.8L12 22L9.2 14.8L2 12L9.2 9.2L12 2Z"/></svg>
        </div>
        Campus<span>Care</span>
    </a>

    <a href="../" class="nav-home">Home</a>
</nav>

<!-- MAIN CONTENT -->
<main class="main">

    <section class="success-card">

        <div class="tick-wrapper" aria-hidden="true">
            <div class="tick-ring"></div>
            <svg class="checkmark-svg" viewBox="0 0 52 52">
                <circle class="checkmark-circle" cx="26" cy="26" r="23"/>
                <path class="checkmark-check" fill="none" stroke-linecap="round" stroke-linejoin="round" d="M15 26.5L22.5 34L37.5 19"/>
            </svg>
        </div>

        <h1>Complaint Submitted Successfully!</h1>

        <p class="subtitle">
            Your complaint has been recorded successfully.
            The campus administration can now review your issue.
        </p>

        <div class="id-box">
            <p class="id-label">Your Complaint ID</p>

            <p class="complaint-id">
                #${complaintId}
            </p>

            <p class="id-note">
                Please save this ID to track your complaint later.
            </p>
        </div>

        <div class="buttons">

            <a href="track" class="btn primary">
                Track Your Complaint
                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
            </a>

            <a href="new" class="btn secondary">
                Submit Another Complaint
            </a>

            <a href="../" class="btn secondary">
                Back to Home
            </a>

        </div>

    </section>

</main>

<!-- FOOTER -->
<footer>
    <strong>CampusCare</strong> &copy; 2026 &mdash; Campus Issue Reporting and Tracking System
</footer>

</body>
</html>