
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusNova | Smart Campus Solutions</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Outfit:wght@400;500;600;700;800&display=swap" rel="stylesheet">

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
            --bg: #f6f8fc;
            --border: #e4eaf3;
            --white: #ffffff;
            --shadow: 0 18px 48px rgba(15, 35, 75, 0.08);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        html { scroll-behavior: smooth; }

        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--bg);
            color: var(--text);
            line-height: 1.6;
            overflow-x: hidden;
        }

        a { text-decoration: none; }

        button, a { -webkit-tap-highlight-color: transparent; }

        /* NAVIGATION */
        nav {
            min-height: 82px;
            padding: 0 8%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: rgba(255, 255, 255, 0.9);
            border-bottom: 1px solid rgba(226, 232, 240, 0.85);
            position: sticky;
            top: 0;
            z-index: 100;
            backdrop-filter: blur(18px);
            -webkit-backdrop-filter: blur(18px);
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 11px;
            color: var(--navy);
            font-family: 'Outfit', sans-serif;
            font-size: 25px;
            font-weight: 800;
            letter-spacing: -0.8px;
        }

        .logo span {
            background: linear-gradient(135deg, var(--primary), var(--cyan));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .logo-icon {
            width: 43px;
            height: 43px;
            display: grid;
            place-items: center;
            color: white;
            border-radius: 14px;
            background: linear-gradient(135deg, #2563eb, #06b6d4);
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.28);
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 32px;
        }

        .nav-links a:not(.nav-button) {
            color: #52617c;
            font-size: 14px;
            font-weight: 700;
            position: relative;
            transition: color 0.25s ease;
        }

        .nav-links a:not(.nav-button)::after {
            content: "";
            position: absolute;
            left: 0;
            bottom: -6px;
            width: 0;
            height: 2px;
            border-radius: 2px;
            background: linear-gradient(90deg, var(--primary), var(--cyan));
            transition: width 0.25s ease;
        }

        .nav-links a:not(.nav-button):hover { color: var(--primary); }
        .nav-links a:not(.nav-button):hover::after { width: 100%; }

        .nav-links .nav-button {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            color: white;
            font-size: 14px;
            font-weight: 700;
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            padding: 12px 21px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.26);
            transition: all 0.25s ease;
        }

        .nav-links .nav-button:hover {
            background: linear-gradient(135deg, #3b82f6, #2563eb);
            transform: translateY(-2px);
            box-shadow: 0 12px 24px rgba(37, 99, 235, 0.35);
        }

        /* STUDENT LOGOUT BUTTON */
        .nav-links a.logout-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            color: #dc2626;
            font-size: 14px;
            font-weight: 700;
            padding: 11px 17px;
            border: 1px solid #fecaca;
            border-radius: 12px;
            background: #fef2f2;
            transition: all 0.25s ease;
        }

        .nav-links a.logout-btn::after {
            display: none;
        }

        .nav-links a.logout-btn:hover {
            color: white;
            background: #dc2626;
            border-color: #dc2626;
            transform: translateY(-2px);
            box-shadow: 0 8px 18px rgba(220, 38, 38, 0.18);
        }

        /* HERO */
        .hero {
            min-height: 700px;
            padding: 88px 8%;
            display: grid;
            grid-template-columns: 1.05fr 0.95fr;
            align-items: center;
            gap: 65px;
            color: white;
            background:
                radial-gradient(circle at 82% 18%, rgba(6, 182, 212, 0.26), transparent 36%),
                radial-gradient(circle at 12% 88%, rgba(79, 70, 229, 0.34), transparent 44%),
                linear-gradient(130deg, #091126 0%, #112247 52%, #153975 100%);
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: "";
            position: absolute;
            width: 540px;
            height: 540px;
            border: 1px solid rgba(103, 232, 249, 0.12);
            border-radius: 50%;
            right: -160px;
            top: -210px;
            box-shadow: 0 0 0 60px rgba(59, 130, 246, 0.04),
                        0 0 0 120px rgba(6, 182, 212, 0.03);
            pointer-events: none;
        }

        .hero::after {
            content: "";
            position: absolute;
            inset: 0;
            background-image:
                linear-gradient(rgba(255, 255, 255, 0.025) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255, 255, 255, 0.025) 1px, transparent 1px);
            background-size: 42px 42px;
            pointer-events: none;
        }

        .hero-content { position: relative; z-index: 2; max-width: 590px; }

        .eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 8px 16px;
            border: 1px solid rgba(125, 211, 252, 0.28);
            border-radius: 30px;
            background: linear-gradient(90deg, rgba(37, 99, 235, 0.22), rgba(6, 182, 212, 0.16));
            color: #bae6fd;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1.5px;
            margin-bottom: 26px;
            backdrop-filter: blur(8px);
        }

        .eyebrow-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #34d399;
            box-shadow: 0 0 12px #34d399;
        }

        .hero h1 {
            font-family: 'Outfit', sans-serif;
            font-size: clamp(43px, 5vw, 68px);
            line-height: 1.07;
            letter-spacing: -2px;
            font-weight: 800;
            margin-bottom: 24px;
        }

        .hero h1 span {
            display: block;
            background: linear-gradient(90deg, #60a5fa, #22d3ee, #6ee7b7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-description {
            max-width: 515px;
            color: #cbd5e1;
            font-size: 16px;
            line-height: 1.85;
            margin-bottom: 34px;
        }

        .hero-actions { display: flex; flex-wrap: wrap; gap: 14px; }

        .primary-btn, .secondary-btn {
            display: inline-flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            padding: 15px 24px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 800;
            transition: all 0.28s ease;
        }

        .primary-btn {
            color: white;
            background: linear-gradient(135deg, #3b82f6, #2563eb 65%, #0284c7);
            box-shadow: 0 12px 26px rgba(37, 99, 235, 0.36);
        }

        .primary-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 16px 32px rgba(37, 99, 235, 0.48);
        }

        .secondary-btn {
            color: white;
            border: 1px solid rgba(186, 230, 253, 0.28);
            background: rgba(255, 255, 255, 0.07);
            backdrop-filter: blur(8px);
        }

        .secondary-btn:hover {
            background: rgba(255, 255, 255, 0.15);
            border-color: rgba(186, 230, 253, 0.45);
            transform: translateY(-3px);
        }

        .hero-note {
            display: flex;
            align-items: center;
            gap: 9px;
            margin-top: 28px;
            color: #94a3b8;
            font-size: 13px;
        }

        /* DASHBOARD PREVIEW */
        .preview-wrap { position: relative; z-index: 2; }

        .preview-decoration {
            position: absolute;
            width: 140px;
            height: 140px;
            right: -30px;
            top: -32px;
            border-radius: 34px;
            background: linear-gradient(135deg, #22d3ee, #4f46e5);
            opacity: 0.28;
            filter: blur(18px);
            pointer-events: none;
        }

        .preview {
            position: relative;
            padding: 27px;
            border: 1px solid rgba(186, 230, 253, 0.22);
            border-radius: 24px;
            background: linear-gradient(150deg, rgba(255, 255, 255, 0.14), rgba(15, 23, 42, 0.45));
            backdrop-filter: blur(22px);
            -webkit-backdrop-filter: blur(22px);
            box-shadow: 0 32px 70px rgba(0, 0, 0, 0.35), inset 0 1px 0 rgba(255, 255, 255, 0.22);
            transition: transform 0.35s ease;
        }

        .preview:hover { transform: translateY(-6px); }

        .preview-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 24px;
        }

        .preview-top h3 {
            font-family: 'Outfit', sans-serif;
            font-size: 20px;
            font-weight: 700;
        }

        .live-tag {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 6px 12px;
            color: #6ee7b7;
            background: rgba(16, 185, 129, 0.14);
            border: 1px solid rgba(110, 231, 183, 0.3);
            border-radius: 30px;
            font-size: 10px;
            font-weight: 800;
            letter-spacing: 0.6px;
        }

        .live-tag span {
            width: 6px;
            height: 6px;
            background: #34d399;
            border-radius: 50%;
        }

        .preview-stats {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 13px;
        }

        .stat-card {
            min-height: 142px;
            padding: 18px;
            border-radius: 17px;
            background: rgba(255, 255, 255, 0.075);
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.25s ease;
        }

        .stat-card:hover {
            background: rgba(255, 255, 255, 0.13);
            border-color: rgba(125, 211, 252, 0.25);
            transform: translateY(-3px);
        }

        .stat-icon {
            width: 38px;
            height: 38px;
            display: grid;
            place-items: center;
            margin-bottom: 12px;
            border-radius: 11px;
        }

        .stat-icon.blue { color: #93c5fd; background: rgba(59, 130, 246, 0.22); }
        .stat-icon.amber { color: #fcd34d; background: rgba(245, 158, 11, 0.2); }
        .stat-icon.cyan { color: #67e8f9; background: rgba(6, 182, 212, 0.2); }
        .stat-icon.emerald { color: #6ee7b7; background: rgba(16, 185, 129, 0.2); }

        .stat-card h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 29px;
            line-height: 1.2;
            margin-bottom: 4px;
        }

        .stat-card p { color: #cbd5e1; font-size: 12px; font-weight: 500; }

        .preview-bottom {
            margin-top: 15px;
            padding: 18px;
            border-radius: 17px;
            background: rgba(6, 14, 34, 0.42);
            border: 1px solid rgba(255, 255, 255, 0.08);
        }

        .preview-bottom h4 {
            margin-bottom: 12px;
            color: #94a3b8;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1px;
            text-transform: uppercase;
        }

        .activity {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            padding: 11px 0;
            border-top: 1px solid rgba(255, 255, 255, 0.08);
            color: #f1f5f9;
            font-size: 12.5px;
            font-weight: 600;
        }

        .activity-status {
            flex-shrink: 0;
            padding: 4px 10px;
            border-radius: 20px;
            color: #fcd34d;
            background: rgba(245, 158, 11, 0.15);
            border: 1px solid rgba(245, 158, 11, 0.28);
            font-size: 10.5px;
            font-weight: 800;
        }

        .activity-status.active {
            color: #6ee7b7;
            background: rgba(16, 185, 129, 0.15);
            border-color: rgba(110, 231, 183, 0.3);
        }

        /* COMMON SECTIONS */
        .section { padding: 105px 8%; }

        .section-header {
            max-width: 650px;
            margin: 0 auto 55px;
            text-align: center;
        }

        .section-label {
            display: inline-block;
            padding: 7px 15px;
            margin-bottom: 17px;
            border-radius: 30px;
            color: var(--primary);
            background: linear-gradient(90deg, #eff6ff, #ecfeff);
            border: 1px solid #dbeafe;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1.4px;
        }

        .section-heading {
            color: var(--navy);
            font-family: 'Outfit', sans-serif;
            font-size: clamp(30px, 3.5vw, 43px);
            line-height: 1.18;
            font-weight: 800;
            letter-spacing: -1.2px;
            margin-bottom: 16px;
        }

        .section-description {
            color: var(--muted);
            font-size: 15.5px;
            line-height: 1.8;
        }

        /* FEATURES */
        .features { background: #f8faff; }

        .feature-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .feature-card {
            display: block;
            position: relative;
            overflow: hidden;
            min-height: 268px;
            padding: 34px 30px;
            border: 1px solid var(--border);
            border-radius: 22px;
            background: white;
            box-shadow: 0 6px 24px rgba(15, 35, 75, 0.03);
            color: inherit;
            transition: all 0.32s ease;
        }

        .feature-card::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(90deg, var(--primary), var(--cyan));
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .feature-card::after {
            content: "";
            position: absolute;
            width: 130px;
            height: 130px;
            right: -65px;
            bottom: -65px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(37, 99, 235, 0.12), transparent 70%);
            transition: transform 0.35s ease;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            border-color: #bfd4ff;
            box-shadow: 0 22px 48px rgba(37, 99, 235, 0.1);
        }

        .feature-card:hover::before { opacity: 1; }
        .feature-card:hover::after { transform: scale(2.1); }

        .feature-icon {
            position: relative;
            z-index: 1;
            width: 58px;
            height: 58px;
            display: grid;
            place-items: center;
            margin-bottom: 24px;
            border-radius: 17px;
            color: var(--primary);
            background: linear-gradient(135deg, #eff6ff, #e0f2fe);
            transition: all 0.3s ease;
        }

        .feature-card:hover .feature-icon {
            color: white;
            background: linear-gradient(135deg, #2563eb, #06b6d4);
            transform: scale(1.06);
            box-shadow: 0 8px 18px rgba(37, 99, 235, 0.25);
        }

        .feature-card h3 {
            position: relative;
            z-index: 1;
            color: var(--navy);
            font-family: 'Outfit', sans-serif;
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 11px;
        }

        .feature-card p {
            position: relative;
            z-index: 1;
            color: var(--muted);
            font-size: 14px;
            line-height: 1.8;
        }

        .feature-arrow {
            position: absolute;
            z-index: 2;
            right: 26px;
            top: 34px;
            color: #94a3b8;
            transition: all 0.28s ease;
        }

        .feature-card:hover .feature-arrow {
            color: var(--primary);
            transform: translate(3px, -3px);
        }

        /* PROCESS */
        .process {
            background: linear-gradient(180deg, #eef3fa 0%, #e7eef8 100%);
            border-top: 1px solid #dde6f2;
            border-bottom: 1px solid #dde6f2;
        }

        .process-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .process-card {
            position: relative;
            padding: 36px 28px;
            text-align: center;
            border: 1px solid #e2e8f0;
            border-radius: 22px;
            background: white;
            box-shadow: 0 8px 28px rgba(15, 35, 75, 0.04);
            transition: all 0.3s ease;
        }

        .process-card:hover {
            transform: translateY(-6px);
            border-color: #cbd5e1;
            box-shadow: var(--shadow);
        }

        .process-number {
            width: 56px;
            height: 56px;
            display: grid;
            place-items: center;
            margin: 0 auto 22px;
            border-radius: 18px;
            color: white;
            background: linear-gradient(135deg, #2563eb, #06b6d4);
            box-shadow: 0 10px 22px rgba(37, 99, 235, 0.25);
            font-family: 'Outfit', sans-serif;
            font-size: 19px;
            font-weight: 800;
        }

        .process-card h3 {
            color: var(--navy);
            font-family: 'Outfit', sans-serif;
            font-size: 19px;
            font-weight: 700;
            margin-bottom: 11px;
        }

        .process-card p {
            color: var(--muted);
            font-size: 14px;
            line-height: 1.8;
        }

        /* CTA */
        .cta {
            position: relative;
            overflow: hidden;
            margin: 90px 8%;
            padding: 76px 32px;
            text-align: center;
            border-radius: 28px;
            color: white;
            background:
                radial-gradient(circle at 12% 100%, rgba(34, 211, 238, 0.25), transparent 38%),
                radial-gradient(circle at 92% 10%, rgba(165, 180, 252, 0.22), transparent 35%),
                linear-gradient(125deg, #172554 0%, #2563eb 56%, #0891b2 100%);
            box-shadow: 0 26px 58px rgba(37, 99, 235, 0.24);
        }

        .cta::before, .cta::after {
            content: "";
            position: absolute;
            border: 1px solid rgba(255, 255, 255, 0.12);
            border-radius: 50%;
            pointer-events: none;
        }

        .cta::before {
            width: 260px;
            height: 260px;
            top: -150px;
            left: -80px;
        }

        .cta::after {
            width: 310px;
            height: 310px;
            bottom: -210px;
            right: -100px;
        }

        .cta-content { position: relative; z-index: 1; }

        .cta h2 {
            font-family: 'Outfit', sans-serif;
            font-size: clamp(28px, 3.5vw, 40px);
            line-height: 1.2;
            letter-spacing: -0.7px;
            margin-bottom: 15px;
        }

        .cta p {
            max-width: 520px;
            margin: 0 auto 30px;
            color: #e0f2fe;
            font-size: 15.5px;
            line-height: 1.8;
        }

        .cta .primary-btn {
            color: var(--primary-dark);
            background: white;
            box-shadow: 0 12px 26px rgba(0, 0, 0, 0.16);
        }

        .cta .primary-btn:hover { background: #f8fafc; }

        /* FOOTER */
        footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 25px;
            padding: 44px 8%;
            color: #94a3b8;
            background: #091124;
            border-top: 1px solid rgba(255, 255, 255, 0.06);
        }

        .footer-brand {
            display: flex;
            align-items: center;
            gap: 10px;
            color: white;
            font-family: 'Outfit', sans-serif;
            font-size: 21px;
            font-weight: 800;
            margin-bottom: 6px;
        }

        .footer-brand svg { color: #22d3ee; }
        footer p { font-size: 12.5px; line-height: 1.8; }
        .footer-right { text-align: right; }

        /* ACCESSIBILITY & RESPONSIVE */
        a:focus-visible {
            outline: 3px solid #60a5fa;
            outline-offset: 4px;
        }

        @media (max-width: 1050px) {
            nav { padding: 0 5%; }
            .nav-links { gap: 18px; }
            .hero { padding: 75px 6%; gap: 35px; }
            .section { padding: 85px 6%; }
            .feature-grid { gap: 18px; }
            .feature-card { padding: 28px 24px; }
        }

        @media (max-width: 850px) {
            nav { gap: 15px; }
            .nav-links { gap: 12px; }
            .hero { grid-template-columns: 1fr; gap: 55px; }
            .hero-content { max-width: 650px; }
            .preview-wrap {
                width: 100%;
                max-width: 580px;
                margin: 0 auto;
            }
            .feature-grid, .process-grid {
                grid-template-columns: repeat(2, 1fr);
            }
            .feature-card:last-child, .process-card:last-child {
                grid-column: 1 / -1;
            }
            .footer-right { text-align: left; }
        }

        @media (max-width: 600px) {
            nav {
                min-height: 72px;
                padding: 10px 5%;
                gap: 8px;
            }

            .logo { font-size: 21px; }
            .logo-icon { width: 38px; height: 38px; }

            .nav-links {
                gap: 8px;
                justify-content: flex-end;
            }

            .nav-links a:not(.nav-button) {
                display: none;
            }

            .nav-links .nav-button {
                padding: 10px 12px;
                font-size: 11px;
            }

            .nav-links a.logout-btn {
                display: inline-flex;
                padding: 9px 11px;
                font-size: 11px;
            }

            .hero { padding: 65px 6%; gap: 45px; }
            .hero h1 { font-size: 42px; letter-spacing: -1.5px; }
            .hero-description { font-size: 14.5px; }
            .hero-actions {
                flex-direction: column;
                align-items: stretch;
            }
            .primary-btn, .secondary-btn {
                width: 100%;
                padding: 14px 18px;
            }
            .preview { padding: 20px; border-radius: 20px; }
            .section { padding: 75px 6%; }
            .section-heading { font-size: 31px; }
            .feature-grid, .process-grid { grid-template-columns: 1fr; }
            .feature-card:last-child, .process-card:last-child {
                grid-column: auto;
            }
            .cta {
                margin: 55px 5%;
                padding: 55px 24px;
                border-radius: 22px;
            }
            footer {
                padding: 38px 6%;
                flex-direction: column;
                align-items: flex-start;
                text-align: left;
            }
        }

        @media (max-width: 360px) {
            .logo { font-size: 18px; }
            .nav-links { gap: 5px; }
            .nav-links .nav-button {
                padding: 9px 8px;
                font-size: 10px;
            }
            .nav-links a.logout-btn {
                padding: 8px;
                font-size: 10px;
            }
        }

        @media (prefers-reduced-motion: reduce) {
            *, *::before, *::after {
                scroll-behavior: auto !important;
                animation-duration: 0.01ms !important;
                transition-duration: 0.01ms !important;
            }
        }
    </style>
</head>

<body>

<%
    String contextPath = request.getContextPath();
    boolean studentLoggedIn = session.getAttribute("student") != null;
%>

<!-- NAVIGATION -->
<nav>
    <a href="<%= contextPath %>/" class="logo">
        <div class="logo-icon">
            <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <path d="M12 2L14.8 9.2L22 12L14.8 14.8L12 22L9.2 14.8L2 12L9.2 9.2L12 2Z"/>
            </svg>
        </div>
        Campus<span>Nova</span>
    </a>

    <div class="nav-links">
        <a href="<%= contextPath %>/">Home</a>
        <a href="<%= contextPath %>/complaints">Complaints</a>
        <a href="<%= contextPath %>/complaint/track">Track</a>

        <a href="<%= contextPath %>/complaint/new" class="nav-button">
            Report an Issue
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <line x1="7" y1="17" x2="17" y2="7"/>
                <polyline points="7 7 17 7 17 17"/>
            </svg>
        </a>

        <% if (studentLoggedIn) { %>
            <a href="<%= contextPath %>/student/logout"
               class="logout-btn"
               onclick="return confirm('Are you sure you want to logout?');">
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
                    <polyline points="16 17 21 12 16 7"/>
                    <line x1="21" y1="12" x2="9" y2="12"/>
                </svg>
                Logout
            </a>
        <% } %>
    </div>
</nav>

<!-- HERO -->
<section class="hero">
    <div class="hero-content">
        <div class="eyebrow">
            <span class="eyebrow-dot"></span>
            SMART CAMPUS MANAGEMENT
        </div>

        <h1>
            A Better Campus
            Starts With
            <span>Your Voice.</span>
        </h1>

        <p class="hero-description">
            Your campus, your voice, your responsibility.
            Report problems, follow their progress, and help
            create a cleaner, safer, and better learning environment.
        </p>

        <div class="hero-actions">
            <a href="<%= contextPath %>/complaint/new" class="primary-btn">
                Report an Issue
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="5" y1="12" x2="19" y2="12"/>
                    <polyline points="12 5 19 12 12 19"/>
                </svg>
            </a>

            <a href="<%= contextPath %>/complaints" class="secondary-btn">
                Explore Complaints
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="7" y1="17" x2="17" y2="7"/>
                    <polyline points="7 7 17 7 17 17"/>
                </svg>
            </a>
        </div>

        <p class="hero-note">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#22d3ee" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="20 6 9 17 4 12"/>
            </svg>
            One platform. Better communication. Better campus.
        </p>
    </div>

    <!-- DASHBOARD PREVIEW -->
    <div class="preview-wrap">
        <div class="preview-decoration"></div>

        <div class="preview">
            <div class="preview-top">
                <h3>Campus Overview</h3>
                <span class="live-tag"><span></span>SYSTEM PREVIEW</span>
            </div>

            <div class="preview-stats">
                <div class="stat-card">
                    <div class="stat-icon blue">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                            <polyline points="14 2 14 8 20 8"/>
                            <line x1="16" y1="13" x2="8" y2="13"/>
                            <line x1="16" y1="17" x2="8" y2="17"/>
                        </svg>
                    </div>
                    <h2>01</h2>
                    <p>Complaint Records</p>
                </div>

                <div class="stat-card">
                    <div class="stat-icon amber">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="12" r="10"/>
                            <polyline points="12 6 12 12 16 14"/>
                        </svg>
                    </div>
                    <h2>01</h2>
                    <p>Pending Review</p>
                </div>

                <div class="stat-card">
                    <div class="stat-icon cyan">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="12" r="3"/>
                            <path d="M19.4 15.15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-.33-1.82 1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z"/>
                        </svg>
                    </div>
                    <h2>24/7</h2>
                    <p>Issue Reporting</p>
                </div>

                <div class="stat-card">
                    <div class="stat-icon emerald">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
                            <polyline points="22 4 12 14.01 9 11.01"/>
                        </svg>
                    </div>
                    <h2>01</h2>
                    <p>Simple Process</p>
                </div>
            </div>

            <div class="preview-bottom">
                <h4>Sample Complaint Activity</h4>
                <div class="activity">
                    <span>Broken Classroom Fan</span>
                    <span class="activity-status">Pending</span>
                </div>
                <div class="activity">
                    <span>Real-time Issue Tracking</span>
                    <span class="activity-status active">Available</span>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- FEATURES -->
<section class="section features">
    <div class="section-header">
        <div class="section-label">WHAT WE OFFER</div>
        <h2 class="section-heading">Everything Your Campus Needs</h2>
        <p class="section-description">
            CampusNova makes reporting and managing campus
            problems easier through a single, organised platform.
        </p>
    </div>

    <div class="feature-grid">
        <a href="<%= contextPath %>/complaint/new" class="feature-card">
            <span class="feature-arrow">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="7" y1="17" x2="17" y2="7"/>
                    <polyline points="7 7 17 7 17 17"/>
                </svg>
            </span>
            <div class="feature-icon">
                <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"/>
                    <path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"/>
                </svg>
            </div>
            <h3>Easy Issue Reporting</h3>
            <p>Report electrical, classroom, cleanliness, and other campus-related problems with complete details.</p>
        </a>

        <a href="<%= contextPath %>/complaint/track" class="feature-card">
            <span class="feature-arrow">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="7" y1="17" x2="17" y2="7"/>
                    <polyline points="7 7 17 7 17 17"/>
                </svg>
            </span>
            <div class="feature-icon">
                <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="11" cy="11" r="8"/>
                    <line x1="21" y1="21" x2="16.65" y2="16.65"/>
                </svg>
            </div>
            <h3>Complaint Tracking</h3>
            <p>Look up your complaint ID anytime to check current status updates from pending to resolved.</p>
        </a>

        <a href="<%= contextPath %>/admin/login" class="feature-card">
            <span class="feature-arrow">
                <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="7" y1="17" x2="17" y2="7"/>
                    <polyline points="7 7 17 7 17 17"/>
                </svg>
            </span>
            <div class="feature-icon">
                <svg width="26" height="26" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z"/>
                </svg>
            </div>
            <h3>Admin Management</h3>
            <p>Provide administrators with an organised record of issues to review priorities and manage resolution.</p>
        </a>
    </div>
</section>

<!-- HOW IT WORKS -->
<section class="section process">
    <div class="section-header">
        <div class="section-label">SIMPLE PROCESS</div>
        <h2 class="section-heading">How CampusNova Works</h2>
        <p class="section-description">Three simple steps to make your campus a better place.</p>
    </div>

    <div class="process-grid">
        <div class="process-card">
            <div class="process-number">01</div>
            <h3>Submit Your Complaint</h3>
            <p>Select a category, enter the exact location, and explain the campus issue clearly.</p>
        </div>
        <div class="process-card">
            <div class="process-number">02</div>
            <h3>Administration Reviews</h3>
            <p>Your complaint is logged and made available for campus administration review.</p>
        </div>
        <div class="process-card">
            <div class="process-number">03</div>
            <h3>Track the Progress</h3>
            <p>Follow your complaint ID to check updates as the issue moves toward resolution.</p>
        </div>
    </div>
</section>

<!-- CALL TO ACTION -->
<section class="cta">
    <div class="cta-content">
        <h2>See Something That Needs Attention?</h2>
        <p>
            Don't let campus problems go unnoticed.
            Make your voice count and help keep campus life smooth.
        </p>
        <a href="<%= contextPath %>/complaint/new" class="primary-btn">
            Submit a Complaint
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <line x1="5" y1="12" x2="19" y2="12"/>
                <polyline points="12 5 19 12 12 19"/>
            </svg>
        </a>
    </div>
</section>

<!-- FOOTER -->
<footer>
    <div>
        <div class="footer-brand">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <path d="M12 2L14.8 9.2L22 12L14.8 14.8L12 22L9.2 14.8L2 12L9.2 9.2L12 2Z"/>
            </svg>
            CampusNova
        </div>
        <p>Campus Issue Reporting &amp; Tracking System</p>
    </div>

    <div class="footer-right">
        <p>
            &copy; 2026 CampusNova. All rights reserved.<br>
            Built for a better campus experience.
        </p>
    </div>
</footer>

</body>
</html>