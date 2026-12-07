<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Track Complaint | CampusCare</title>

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

        .nav-link {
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

        .nav-link:hover {
            color: var(--primary);
            border-color: #bfdbfe;
            background: #eff6ff;
        }

        /* ================= PAGE HEADER ================= */
        .page-header {
            background:
                radial-gradient(circle at 85% 20%, rgba(56, 189, 248, 0.22), transparent 35%),
                linear-gradient(135deg, #0b132b 0%, #16264c 60%, #193b7a 100%);
            color: white;
            padding: 54px 8% 96px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .page-header::after {
            content: "";
            position: absolute;
            inset: 0;
            background-image:
                linear-gradient(rgba(255, 255, 255, 0.03) 1px, transparent 1px),
                linear-gradient(90deg, rgba(255, 255, 255, 0.03) 1px, transparent 1px);
            background-size: 36px 36px;
            pointer-events: none;
        }

        .header-inner {
            max-width: 720px;
            margin: 0 auto;
            position: relative;
            z-index: 2;
        }

        .tag {
            display: inline-block;
            background: rgba(255, 255, 255, 0.08);
            border: 1px solid rgba(255, 255, 255, 0.16);
            color: #93c5fd;
            padding: 6px 16px;
            border-radius: 30px;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 1.2px;
            text-transform: uppercase;
            margin-bottom: 16px;
        }

        .page-header h1 {
            font-family: 'Outfit', sans-serif;
            font-size: clamp(30px, 4.5vw, 40px);
            font-weight: 800;
            letter-spacing: -0.8px;
            margin-bottom: 10px;
        }

        .page-header p {
            color: #cbd5e1;
            font-size: 15.5px;
            line-height: 1.7;
        }

        /* ================= CONTAINER ================= */
        .container {
            max-width: 820px;
            width: 100%;
            margin: -54px auto 48px;
            padding: 0 20px;
            position: relative;
            z-index: 10;
            flex: 1;
        }

        /* ================= SEARCH CARD ================= */
        .search-card {
            background: white;
            padding: 32px;
            border-radius: 20px;
            box-shadow: 0 18px 45px rgba(15, 23, 42, 0.08);
            border: 1px solid var(--border-light);
            margin-bottom: 24px;
        }

        .search-card label {
            display: block;
            font-size: 14px;
            font-weight: 700;
            color: var(--dark);
            margin-bottom: 12px;
        }

        .search-box {
            display: flex;
            gap: 12px;
        }

        .input-wrap {
            position: relative;
            flex: 1;
            min-width: 0;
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

        .search-box input {
            width: 100%;
            padding: 14px 16px 14px 44px;
            border: 1.5px solid var(--border-light);
            border-radius: 12px;
            font-family: 'DM Sans', sans-serif;
            font-size: 15px;
            color: var(--dark);
            background: #f8fafc;
            outline: none;
            transition: all 0.2s ease;
        }

        .search-box input:focus {
            background: white;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
        }

        .input-wrap:focus-within .input-icon {
            color: var(--primary);
        }

        .search-box button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            background: var(--primary);
            color: white;
            border: none;
            padding: 0 24px;
            border-radius: 12px;
            font-family: 'DM Sans', sans-serif;
            font-weight: 700;
            font-size: 14.5px;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.25);
            transition: all 0.2s ease;
        }

        .search-box button:hover {
            background: var(--primary-hover);
            transform: translateY(-2px);
            box-shadow: 0 12px 24px rgba(37, 99, 235, 0.35);
        }

        .error {
            margin-top: 16px;
            padding: 13px 16px;
            border-radius: 11px;
            background: #fef2f2;
            border: 1px solid #fecaca;
            color: #dc2626;
            font-size: 14px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        /* ================= RESULT CARD ================= */
        .result-card {
            background: white;
            padding: 34px;
            border-radius: 20px;
            box-shadow: 0 18px 45px rgba(15, 23, 42, 0.07);
            border: 1px solid var(--border-light);
        }

        .result-top {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 16px;
            flex-wrap: wrap;
            padding-bottom: 22px;
            border-bottom: 1px solid var(--border-light);
        }

        .result-top h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 22px;
            font-weight: 700;
            color: var(--dark);
        }

        .complaint-id {
            display: inline-block;
            color: var(--primary);
            background: #eff6ff;
            border: 1px solid #dbeafe;
            font-family: 'Outfit', sans-serif;
            font-weight: 700;
            font-size: 12.5px;
            padding: 3px 10px;
            border-radius: 20px;
            margin-top: 8px;
        }

        .status {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 8px 16px;
            border-radius: 30px;
            font-size: 12.5px;
            font-weight: 700;
        }

        .status-dot {
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: currentColor;
        }

        .pending {
            background: #fffbeb;
            color: #d97706;
            border: 1px solid #fde68a;
        }

        .progress {
            background: #eff6ff;
            color: #2563eb;
            border: 1px solid #bfdbfe;
        }

        .resolved {
            background: #ecfdf5;
            color: #059669;
            border: 1px solid #a7f3d0;
        }

        .details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
            padding-top: 26px;
        }

        .detail {
            background: #f8fafc;
            border: 1px solid #f1f5f9;
            padding: 16px 18px;
            border-radius: 14px;
        }

        .detail label {
            display: block;
            font-size: 11.5px;
            color: var(--text-muted);
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.7px;
            margin-bottom: 6px;
        }

        .detail p {
            font-size: 15px;
            font-weight: 600;
            color: var(--dark);
            line-height: 1.65;
            overflow-wrap: anywhere;
        }

        .description {
            grid-column: 1 / -1;
        }

        .help-text {
            text-align: center;
            color: var(--text-muted);
            font-size: 13.5px;
            margin-top: 24px;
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
        @media (max-width: 640px) {
            nav {
                padding: 0 5%;
                height: 70px;
            }

            .logo {
                font-size: 21px;
            }

            .page-header {
                padding: 42px 6% 84px;
            }

            .container {
                margin: -46px auto 40px;
            }

            .search-card, .result-card {
                padding: 22px 18px;
                border-radius: 16px;
            }

            .search-box {
                flex-direction: column;
            }

            .search-box button {
                padding: 14px 20px;
                width: 100%;
            }

            .details {
                grid-template-columns: 1fr;
                gap: 14px;
            }

            .description {
                grid-column: auto;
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

    <a href="../" class="nav-link">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="19" y1="12" x2="5" y2="12"></line><polyline points="12 19 5 12 12 5"></polyline></svg>
        Back to Home
    </a>
</nav>

<!-- HEADER -->
<header class="page-header">
    <div class="header-inner">
        <div class="tag">Complaint Tracking</div>
        <h1>Track Your Complaint</h1>
        <p>Stay updated on your campus complaint. Enter your complaint ID below to check its current status.</p>
    </div>
</header>

<!-- MAIN -->
<main class="container">

    <section class="search-card">
        <form action="track" method="post">
            <label for="complaintId">Enter Your Complaint ID</label>

            <div class="search-box">
                <div class="input-wrap">
                    <span class="input-icon">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"></circle><line x1="21" y1="21" x2="16.65" y2="16.65"></line></svg>
                    </span>
                    <input
                        type="number"
                        id="complaintId"
                        name="id"
                        min="1"
                        placeholder="Example: 1"
                        required>
                </div>

                <button type="submit">
                    Track Complaint
                    <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
                </button>
            </div>
        </form>

        <c:if test="${not empty error}">
            <div class="error">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                <span><c:out value="${error}"/></span>
            </div>
        </c:if>
    </section>

    <c:if test="${not empty complaint}">
        <section class="result-card">

            <div class="result-top">
                <div>
                    <h2><c:out value="${complaint.title}"/></h2>
                    <span class="complaint-id">Complaint ID: #<c:out value="${complaint.id}"/></span>
                </div>

                <c:choose>
                    <c:when test="${complaint.status == 'Resolved'}">
                        <span class="status resolved"><span class="status-dot"></span>Resolved</span>
                    </c:when>

                    <c:when test="${complaint.status == 'In Progress'}">
                        <span class="status progress"><span class="status-dot"></span>In Progress</span>
                    </c:when>

                    <c:otherwise>
                        <span class="status pending"><span class="status-dot"></span>Pending</span>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="details">

                <div class="detail">
                    <label>Category</label>
                    <p><c:out value="${complaint.category}"/></p>
                </div>

                <div class="detail">
                    <label>Location</label>
                    <p><c:out value="${complaint.location}"/></p>
                </div>

                <div class="detail">
                    <label>Priority</label>
                    <p><c:out value="${complaint.priority}"/></p>
                </div>

                <div class="detail">
                    <label>Current Status</label>
                    <p><c:out value="${complaint.status}"/></p>
                </div>

                <div class="detail description">
                    <label>Description</label>
                    <p><c:out value="${complaint.description}"/></p>
                </div>

            </div>
        </section>
    </c:if>

    <p class="help-text">
        Need help? Contact your campus administration for further assistance.
    </p>

</main>

<!-- FOOTER -->
<footer>
    <strong>CampusCare</strong> &copy; 2026 &mdash; Making your campus better, together.
</footer>

</body>
</html>