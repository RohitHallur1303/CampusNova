<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Report an Issue | CampusCare</title>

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
            --dark: #0f172a;
            --text-main: #1e293b;
            --text-muted: #64748b;
            --bg-light: #f1f5f9;
            --border-light: #e2e8f0;
        }

        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--bg-light);
            color: var(--text-main);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        a {
            text-decoration: none;
        }

        /* ================= NAVIGATION ================= */
        nav {
            height: 78px;
            background: rgba(255, 255, 255, 0.9);
            padding: 0 8%;
            display: flex;
            align-items: center;
            justify-content: space-between;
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

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: var(--text-muted);
            font-size: 14px;
            font-weight: 600;
            padding: 9px 16px;
            border-radius: 10px;
            background: #f8fafc;
            border: 1px solid var(--border-light);
            transition: all 0.2s ease;
        }

        .back-link:hover {
            color: var(--primary);
            border-color: #bfdbfe;
            background: #eff6ff;
            transform: translateX(-2px);
        }

        /* ================= HERO BANNER ================= */
        .hero {
            background:
                radial-gradient(circle at 85% 20%, rgba(56, 189, 248, 0.2), transparent 35%),
                linear-gradient(135deg, #0b132b 0%, #16264c 60%, #193b7a 100%);
            color: white;
            padding: 56px 8% 95px;
            position: relative;
            overflow: hidden;
        }

        .hero::after {
            content: "";
            position: absolute;
            inset: 0;
            background-image:
                linear-gradient(rgba(255, 255, 255, 0.03) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255, 255, 255, 0.03) 1px, transparent 1px);
            background-size: 36px 36px;
            pointer-events: none;
        }

        .hero-inner {
            max-width: 820px;
            margin: 0 auto;
            position: relative;
            z-index: 2;
        }

        .breadcrumb {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
            color: #93c5fd;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.14);
            padding: 6px 14px;
            border-radius: 30px;
            margin-bottom: 18px;
        }

        .hero h1 {
            font-family: 'Outfit', sans-serif;
            font-size: clamp(28px, 4vw, 38px);
            font-weight: 800;
            letter-spacing: -0.8px;
            margin-bottom: 10px;
        }

        .hero .subtitle {
            color: #cbd5e1;
            font-size: 15.5px;
            line-height: 1.7;
            max-width: 560px;
        }

        /* ================= MAIN FORM CARD ================= */
        .main {
            max-width: 820px;
            width: 100%;
            margin: -55px auto 50px;
            padding: 0 20px;
            position: relative;
            z-index: 10;
            flex: 1;
        }

        .form-card {
            background: white;
            border-radius: 22px;
            padding: 42px;
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.08);
            border: 1px solid rgba(226, 232, 240, 0.9);
        }

        .form-heading {
            display: flex;
            align-items: flex-start;
            gap: 16px;
            margin-bottom: 32px;
            padding-bottom: 24px;
            border-bottom: 1px solid var(--border-light);
        }

        .heading-icon {
            width: 48px;
            height: 48px;
            border-radius: 14px;
            background: linear-gradient(135deg, #eff6ff, #dbeafe);
            color: var(--primary);
            display: grid;
            place-items: center;
            flex-shrink: 0;
        }

        .form-heading h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 22px;
            font-weight: 700;
            color: var(--dark);
            margin-bottom: 4px;
        }

        .form-heading p {
            font-size: 14px;
            color: var(--text-muted);
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
        }

        .form-group {
            margin-bottom: 24px;
        }

        label.field-label {
            display: flex;
            align-items: center;
            justify-content: space-between;
            font-size: 13.5px;
            font-weight: 700;
            color: #334155;
            margin-bottom: 9px;
        }

        .required {
            color: #ef4444;
            margin-left: 2px;
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            pointer-events: none;
            transition: color 0.2s;
        }

        input, select, textarea {
            width: 100%;
            padding: 13px 16px;
            border: 1.5px solid var(--border-light);
            border-radius: 12px;
            outline: none;
            background: #f8fafc;
            color: var(--dark);
            font-family: 'DM Sans', sans-serif;
            font-size: 14.5px;
            transition: all 0.2s ease;
        }

        .has-icon input,
        .has-icon select {
            padding-left: 44px;
        }

        select {
            appearance: none;
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%2364748b' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='6 9 12 15 18 9'%3E%3C/polyline%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 16px center;
            padding-right: 42px;
            cursor: pointer;
        }

        input:hover, select:hover, textarea:hover {
            border-color: #cbd5e1;
        }

        input:focus, select:focus, textarea:focus {
            border-color: var(--primary);
            background: white;
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
        }

        .input-wrapper:focus-within .input-icon {
            color: var(--primary);
        }

        textarea {
            min-height: 135px;
            resize: vertical;
            line-height: 1.6;
        }

        /* ================= INTERACTIVE PRIORITY SELECTOR ================= */
        .priority-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 14px;
        }

        .priority-option input[type="radio"] {
            display: none;
        }

        .priority-card {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 13px 16px;
            border: 1.5px solid var(--border-light);
            border-radius: 12px;
            background: #f8fafc;
            cursor: pointer;
            transition: all 0.2s ease;
            user-select: none;
        }

        .priority-card:hover {
            background: white;
            border-color: #cbd5e1;
        }

        .priority-dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        .dot-low { background: #10b981; box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.15); }
        .dot-medium { background: #f59e0b; box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.15); }
        .dot-high { background: #ef4444; box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.15); }

        .priority-text strong {
            display: block;
            font-size: 13.5px;
            color: var(--dark);
        }

        .priority-text span {
            display: block;
            font-size: 11.5px;
            color: var(--text-muted);
        }

        /* Checked States */
        .priority-option input[value="Low"]:checked + .priority-card {
            border-color: #10b981;
            background: #ecfdf5;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.1);
        }

        .priority-option input[value="Medium"]:checked + .priority-card {
            border-color: #f59e0b;
            background: #fffbeb;
            box-shadow: 0 4px 12px rgba(245, 158, 11, 0.1);
        }

        .priority-option input[value="High"]:checked + .priority-card {
            border-color: #ef4444;
            background: #fef2f2;
            box-shadow: 0 4px 12px rgba(239, 68, 68, 0.1);
        }

        .hint-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 8px;
        }

        .hint {
            font-size: 12px;
            color: var(--text-muted);
        }

        .char-count {
            font-size: 12px;
            font-weight: 600;
            color: #94a3b8;
        }

        /* ================= SUBMIT AREA ================= */
        .submit-area {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            border-top: 1px solid var(--border-light);
            padding-top: 28px;
            margin-top: 10px;
        }

        .submit-note {
            display: flex;
            align-items: center;
            gap: 7px;
            color: var(--text-muted);
            font-size: 13px;
        }

        .buttons {
            display: flex;
            gap: 12px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            border: none;
            border-radius: 11px;
            padding: 13px 24px;
            font-family: 'DM Sans', sans-serif;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.25s ease;
        }

        .cancel {
            background: #f1f5f9;
            color: #475569;
            border: 1px solid var(--border-light);
        }

        .cancel:hover {
            background: #e2e8f0;
            color: var(--dark);
        }

        .submit {
            background: var(--primary);
            color: white;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.25);
        }

        .submit:hover {
            background: var(--primary-hover);
            transform: translateY(-2px);
            box-shadow: 0 12px 25px rgba(37, 99, 235, 0.35);
        }

        /* ================= FOOTER ================= */
        footer {
            text-align: center;
            padding: 28px 20px;
            color: var(--text-muted);
            font-size: 13px;
            border-top: 1px solid var(--border-light);
            background: white;
        }

        /* ================= RESPONSIVE ================= */
        @media (max-width: 680px) {
            nav {
                padding: 0 5%;
                height: 70px;
            }

            .logo {
                font-size: 21px;
            }

            .hero {
                padding: 42px 6% 80px;
            }

            .form-card {
                padding: 28px 20px;
                border-radius: 18px;
            }

            .form-row,
            .priority-grid {
                grid-template-columns: 1fr;
                gap: 12px;
            }

            .form-row {
                gap: 0;
            }

            .submit-area {
                flex-direction: column;
                align-items: stretch;
            }

            .buttons {
                flex-direction: column-reverse;
            }

            .btn {
                width: 100%;
            }
        }
    </style>
</head>

<body>

<!-- NAVIGATION -->
<nav>
    <a href="${pageContext.request.contextPath}/" class="logo">
        <div class="logo-icon">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2L14.8 9.2L22 12L14.8 14.8L12 22L9.2 14.8L2 12L9.2 9.2L12 2Z"/></svg>
        </div>
        Campus<span>Care</span>
    </a>

    <a href="${pageContext.request.contextPath}/" class="back-link">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="19" y1="12" x2="5" y2="12"></line><polyline points="12 19 5 12 12 5"></polyline></svg>
        Back to Home
    </a>
</nav>

<!-- HERO -->
<section class="hero">
    <div class="hero-inner">
        <div class="breadcrumb">
            <span>Home</span>
            <span>/</span>
            <span>Report an Issue</span>
        </div>
        <h1>Report a Campus Issue</h1>
        <p class="subtitle">
            Help us improve your campus environment by reporting maintenance, cleanliness, or facility issues that need attention.
        </p>
    </div>
</section>

<!-- MAIN FORM -->
<div class="main">
    <div class="form-card">

        <div class="form-heading">
            <div class="heading-icon">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 0 1 3 3L12 15l-4 1 1-4 9.5-9.5z"></path></svg>
            </div>
            <div>
                <h2>Complaint Information</h2>
                <p>Fill out the details below so the administration can resolve the issue quickly.</p>
            </div>
        </div>

        <form action="submit" method="post">

            <!-- TITLE -->
            <div class="form-group">
                <label class="field-label" for="title">
                    <span>Complaint Title <span class="required">*</span></span>
                </label>
                <div class="input-wrapper has-icon">
                    <span class="input-icon">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="4" y1="9" x2="20" y2="9"></line><line x1="4" y1="15" x2="20" y2="15"></line><line x1="10" y1="3" x2="8" y2="21"></line><line x1="16" y1="3" x2="14" y2="21"></line></svg>
                    </span>
                    <input type="text" id="title" name="title"
                           placeholder="Example: Classroom ceiling fan not working"
                           maxlength="100" required>
                </div>
            </div>

            <!-- CATEGORY & LOCATION -->
            <div class="form-row">
                <div class="form-group">
                    <label class="field-label" for="category">
                        <span>Category <span class="required">*</span></span>
                    </label>
                    <div class="input-wrapper has-icon">
                        <span class="input-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
                        </span>
                        <select id="category" name="category" required>
                            <option value="">Select a category</option>
                            <option value="Electrical">Electrical</option>
                            <option value="Cleanliness">Cleanliness</option>
                            <option value="Classroom">Classroom</option>
                            <option value="Water Supply">Water Supply</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label class="field-label" for="location">
                        <span>Location <span class="required">*</span></span>
                    </label>
                    <div class="input-wrapper has-icon">
                        <span class="input-icon">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                        </span>
                        <input type="text" id="location" name="location"
                               placeholder="Example: Block A, Room 204"
                               maxlength="100" required>
                    </div>
                </div>
            </div>

            <!-- PRIORITY CARDS -->
            <div class="form-group">
                <label class="field-label">
                    <span>Priority Level <span class="required">*</span></span>
                </label>

                <div class="priority-grid">
                    <label class="priority-option">
                        <input type="radio" name="priority" value="Low" required>
                        <div class="priority-card">
                            <span class="priority-dot dot-low"></span>
                            <div class="priority-text">
                                <strong>Low</strong>
                                <span>Minor inconvenience</span>
                            </div>
                        </div>
                    </label>

                    <label class="priority-option">
                        <input type="radio" name="priority" value="Medium" checked required>
                        <div class="priority-card">
                            <span class="priority-dot dot-medium"></span>
                            <div class="priority-text">
                                <strong>Medium</strong>
                                <span>Needs standard fix</span>
                            </div>
                        </div>
                    </label>

                    <label class="priority-option">
                        <input type="radio" name="priority" value="High" required>
                        <div class="priority-card">
                            <span class="priority-dot dot-high"></span>
                            <div class="priority-text">
                                <strong>High</strong>
                                <span>Urgent attention</span>
                            </div>
                        </div>
                    </label>
                </div>
            </div>

            <!-- DESCRIPTION -->
            <div class="form-group">
                <label class="field-label" for="description">
                    <span>Description <span class="required">*</span></span>
                </label>

                <textarea id="description" name="description"
                          placeholder="Describe the issue clearly (what happened, since when, and any safety concerns)..."
                          maxlength="1000" required
                          oninput="document.getElementById('charCount').textContent = this.value.length + ' / 1000'"></textarea>

                <div class="hint-row">
                    <span class="hint">Include helpful details to speed up resolution.</span>
                    <span class="char-count" id="charCount">0 / 1000</span>
                </div>
            </div>

            <!-- SUBMIT AREA -->
            <div class="submit-area">
                <p class="submit-note">
                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="#3b82f6" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="16" x2="12" y2="12"></line><line x1="12" y1="8" x2="12.01" y2="8"></line></svg>
                    Fields marked with <span class="required">*</span> are required.
                </p>

                <div class="buttons">
                    <a href="${pageContext.request.contextPath}/" class="btn cancel">
                        Cancel
                    </a>

                    <button type="submit" class="btn submit">
                        Submit Complaint
                        <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="22" y1="2" x2="11" y2="13"></line><polygon points="22 2 15 22 11 13 2 9 22 2"></polygon></svg>
                    </button>
                </div>
            </div>

        </form>

    </div>
</div>

<!-- FOOTER -->
<footer>
    <strong>CampusCare</strong> &copy; 2026 &mdash; Campus Issue Reporting and Tracking System
</footer>

</body>
</html>