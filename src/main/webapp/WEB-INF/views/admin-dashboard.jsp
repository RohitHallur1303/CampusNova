<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<c:set var="pendingCount" value="0"/>
<c:set var="progressCount" value="0"/>
<c:set var="resolvedCount" value="0"/>

<c:forEach var="item" items="${complaints}">
    <c:if test="${item.status == 'Pending'}">
        <c:set var="pendingCount" value="${pendingCount + 1}"/>
    </c:if>
    <c:if test="${item.status == 'In Progress'}">
        <c:set var="progressCount" value="${progressCount + 1}"/>
    </c:if>
    <c:if test="${item.status == 'Resolved'}">
        <c:set var="resolvedCount" value="${resolvedCount + 1}"/>
    </c:if>
</c:forEach>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | CampusCare</title>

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
            --bg: #f4f7fc;
            --border: #e2e8f0;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'DM Sans', sans-serif;
            background: var(--bg);
            color: var(--text);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        a { text-decoration: none; }

        /* NAVBAR */
        .navbar {
            min-height: 78px;
            background: rgba(255,255,255,0.92);
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 12px 7%;
            border-bottom: 1px solid var(--border);
            position: sticky;
            top: 0;
            z-index: 100;
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            gap: 15px;
        }

        .logo {
            display: inline-flex;
            align-items: center;
            gap: 11px;
            font-family: 'Outfit', sans-serif;
            font-size: 25px;
            font-weight: 800;
            color: var(--navy);
            letter-spacing: -0.7px;
        }

        .logo span {
            background: linear-gradient(135deg, var(--primary), var(--cyan));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .logo-icon {
            width: 39px;
            height: 39px;
            border-radius: 12px;
            background: linear-gradient(135deg, #2563eb, #06b6d4);
            display: grid;
            place-items: center;
            color: white;
            box-shadow: 0 8px 18px rgba(37,99,235,0.25);
        }

        .nav-right {
            display: flex;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .nav-right a {
            color: var(--muted);
            font-size: 13.5px;
            font-weight: 700;
            transition: color 0.2s ease;
        }

        .nav-right a:hover { color: var(--primary); }

        .admin-tag {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            background: linear-gradient(90deg,#eff6ff,#ecfeff);
            border: 1px solid #bfdbfe;
            color: var(--primary-dark);
            padding: 8px 14px;
            border-radius: 30px;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 0.7px;
        }

        /* NEW LOGOUT BUTTON */
        .logout-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 7px;
            background: #fef2f2;
            color: #dc2626 !important;
            border: 1px solid #fecaca;
            padding: 9px 15px;
            border-radius: 9px;
            font-size: 12.5px !important;
            font-weight: 800 !important;
            transition: all 0.2s ease;
        }

        .logout-btn:hover {
            background: #dc2626;
            color: white !important;
            border-color: #dc2626;
        }

        /* HERO BANNER */
        .admin-banner {
            background:
                radial-gradient(circle at 85% 20%, rgba(34,211,238,0.24), transparent 38%),
                radial-gradient(circle at 10% 85%, rgba(79,70,229,0.34), transparent 45%),
                linear-gradient(130deg,#091126 0%,#12244c 55%,#163b78 100%);
            color: white;
            padding: 46px 7% 92px;
            position: relative;
            overflow: hidden;
        }

        .admin-banner::after {
            content: "";
            position: absolute;
            inset: 0;
            background-image:
                linear-gradient(rgba(255,255,255,0.025) 1px,transparent 1px),
                linear-gradient(90deg,rgba(255,255,255,0.025) 1px,transparent 1px);
            background-size: 38px 38px;
            pointer-events: none;
        }

        .banner-inner {
            max-width: 1400px;
            margin: 0 auto;
            position: relative;
            z-index: 2;
        }

        .welcome-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .eyebrow {
            display: inline-block;
            color: #93c5fd;
            background: rgba(255,255,255,0.08);
            border: 1px solid rgba(147,197,253,0.22);
            padding: 5px 13px;
            border-radius: 30px;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 1.4px;
            text-transform: uppercase;
            margin-bottom: 12px;
        }

        .welcome-section h1 {
            font-family: 'Outfit', sans-serif;
            font-size: clamp(28px,3.6vw,38px);
            font-weight: 800;
            letter-spacing: -0.8px;
        }

        .welcome-section p {
            color: #cbd5e1;
            font-size: 14.5px;
            margin-top: 6px;
        }

        .overview-label {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            background: rgba(255,255,255,0.09);
            border: 1px solid rgba(255,255,255,0.18);
            padding: 11px 17px;
            border-radius: 12px;
            color: #e2e8f0;
            font-size: 12px;
            font-weight: 700;
        }

        .live-dot {
            width: 8px;
            height: 8px;
            background: #34d399;
            border-radius: 50%;
            box-shadow: 0 0 10px #34d399;
        }

        /* MAIN CONTAINER */
        .container {
            max-width: 1400px;
            width: 100%;
            margin: -58px auto 48px;
            padding: 0 30px;
            position: relative;
            z-index: 10;
            flex: 1;
        }

        /* STATISTICS */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4,1fr);
            gap: 18px;
            margin-bottom: 34px;
        }

        .stat-card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 18px;
            padding: 22px;
            box-shadow: 0 12px 30px rgba(15,23,42,0.05);
            transition: all 0.25s ease;
        }

        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 18px 38px rgba(37,99,235,0.09);
        }

        .stat-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 16px;
        }

        .stat-name {
            color: var(--muted);
            font-size: 11.5px;
            font-weight: 800;
            letter-spacing: 0.7px;
        }

        .stat-icon {
            width: 40px;
            height: 40px;
            border-radius: 12px;
            display: grid;
            place-items: center;
        }

        .stat-card h2 {
            font-family: 'Outfit',sans-serif;
            font-size: 32px;
            font-weight: 800;
            color: var(--navy);
            line-height: 1.1;
        }

        .stat-card small {
            display: block;
            color: #94a3b8;
            font-size: 12px;
            margin-top: 6px;
        }

        .total .stat-icon { color:#2563eb; background:#eff6ff; }
        .pending .stat-icon { color:#d97706; background:#fffbeb; }
        .progress .stat-icon { color:#0891b2; background:#ecfeff; }
        .resolved .stat-icon { color:#059669; background:#ecfdf5; }

        .total { border-top:3px solid #2563eb; }
        .pending { border-top:3px solid #f59e0b; }
        .progress { border-top:3px solid #06b6d4; }
        .resolved { border-top:3px solid #10b981; }

        /* TABLE */
        .table-card {
            background: white;
            border: 1px solid var(--border);
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 14px 36px rgba(15,23,42,0.05);
        }

        .table-header {
            padding: 22px 26px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
            border-bottom: 1px solid var(--border);
        }

        .table-header h2 {
            font-family: 'Outfit',sans-serif;
            font-size: 20px;
            font-weight: 700;
            color: var(--navy);
        }

        .table-header p {
            color: var(--muted);
            font-size: 12.5px;
            margin-top: 4px;
        }

        .header-tools {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .search-input {
            padding: 8.5px 13px;
            border: 1.5px solid var(--border);
            border-radius: 9px;
            font-family: inherit;
            font-size: 12.5px;
            color: var(--navy);
            background: #f8fafc;
            outline: none;
            width: 210px;
        }

        .search-input:focus {
            background: white;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(37,99,235,0.1);
        }

        .filter-select {
            padding: 8.5px 12px;
            border: 1.5px solid var(--border);
            border-radius: 9px;
            font-family: inherit;
            font-size: 12.5px;
            font-weight: 600;
            color: #334155;
            background: #f8fafc;
            outline: none;
            cursor: pointer;
        }

        .table-count {
            background: #eff6ff;
            border: 1px solid #dbeafe;
            color: var(--primary);
            padding: 8px 13px;
            border-radius: 9px;
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 0.5px;
        }

        .table-scroll { overflow-x: auto; }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1150px;
        }

        th {
            background: #f8fafc;
            color: #64748b;
            text-align: left;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 16px 18px;
            white-space: nowrap;
            border-bottom: 1px solid var(--border);
        }

        td {
            padding: 18px;
            border-bottom: 1px solid #f1f5f9;
            font-size: 13px;
            color: #475569;
            vertical-align: middle;
        }

        tbody tr { transition: background 0.18s ease; }
        tbody tr:hover { background: #f8fbff; }
        tbody tr:last-child td { border-bottom: none; }

        .serial-number { color:#94a3b8; font-weight:700; }

        .complaint-id {
            color: var(--primary);
            font-family: 'Outfit',sans-serif;
            font-weight: 700;
            font-size: 13.5px;
            white-space: nowrap;
        }

        .complaint-title {
            color: var(--navy);
            font-weight: 700;
            max-width: 200px;
        }

        .category {
            display: inline-block;
            background: #f1f5f9;
            color: #334155;
            padding: 5px 11px;
            border-radius: 8px;
            font-size: 11.5px;
            font-weight: 700;
            white-space: nowrap;
        }

        .priority {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            font-weight: 700;
            font-size: 12.5px;
            white-space: nowrap;
        }

        .priority::before {
            content: "";
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: currentColor;
        }

        .priority-high { color:#dc2626; }
        .priority-medium { color:#d97706; }
        .priority-low { color:#059669; }

        .status-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 11.5px;
            font-weight: 700;
            white-space: nowrap;
        }

        .status-badge::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
        }

        .status-pending {
            background:#fffbeb;
            color:#d97706;
            border:1px solid #fde68a;
        }

        .status-progress {
            background:#eff6ff;
            color:#2563eb;
            border:1px solid #bfdbfe;
        }

        .status-resolved {
            background:#ecfdf5;
            color:#059669;
            border:1px solid #a7f3d0;
        }

        .status-form {
            display: flex;
            align-items: center;
            gap: 7px;
        }

        select.status-select {
            padding: 8px 11px;
            border: 1.5px solid var(--border);
            border-radius: 8px;
            background: #fff;
            color: var(--navy);
            font-family: inherit;
            font-size: 12px;
            font-weight: 600;
            outline: none;
            cursor: pointer;
        }

        select.status-select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(37,99,235,0.1);
        }

        .save-btn {
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 8px;
            padding: 9px 14px;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .save-btn:hover {
            background: var(--primary-dark);
            transform: translateY(-1px);
        }

        .delete-form { margin: 0; }

        .delete-btn {
            background: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
            border-radius: 8px;
            padding: 9px 14px;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .delete-btn:hover {
            background: #dc2626;
            color: white;
            border-color: #dc2626;
        }

        /* EMPTY STATE */
        .empty {
            text-align: center;
            padding: 76px 20px;
        }

        .empty-icon {
            width: 64px;
            height: 64px;
            border-radius: 20px;
            background: #ecfdf5;
            color: #059669;
            display: grid;
            place-items: center;
            margin: 0 auto 18px;
        }

        .empty h3 {
            font-family: 'Outfit',sans-serif;
            color: var(--navy);
            font-size: 21px;
            font-weight: 700;
        }

        .empty p {
            color: var(--muted);
            font-size: 13.5px;
            margin-top: 8px;
        }

        /* FOOTER */
        .footer {
            text-align: center;
            color: var(--muted);
            font-size: 12.5px;
            padding: 28px 15px;
            background: white;
            border-top: 1px solid var(--border);
        }

        /* RESPONSIVE */
        @media (max-width:1000px) {
            .stats-grid { grid-template-columns: repeat(2,1fr); }
        }

        @media (max-width:650px) {
            .navbar {
                min-height: 72px;
                padding: 14px 5%;
                gap: 12px;
                flex-wrap: wrap;
            }

            .logo { font-size: 22px; }
            .nav-right { gap: 12px; }
            .nav-right a { font-size: 12px; }

            .admin-banner { padding: 36px 5% 84px; }

            .container {
                margin: -48px auto 36px;
                padding: 0 15px;
            }

            .stats-grid { gap: 12px; }
            .stat-card { padding: 16px; }
            .stat-card h2 { font-size: 27px; }
            .table-header { padding: 20px; }
            .search-input { width: 100%; }
        }

        @media (max-width:400px) {
            .stats-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>

<body>

<%
    String contextPath = request.getContextPath();
%>

<!-- NAVBAR -->
<nav class="navbar">

    <a href="<%= contextPath %>/" class="logo">
        <div class="logo-icon">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                 stroke="currentColor" stroke-width="2.5"
                 stroke-linecap="round" stroke-linejoin="round">
                <path d="M12 2L14.8 9.2L22 12L14.8 14.8L12 22L9.2 14.8L2 12L9.2 9.2L12 2Z"/>
            </svg>
        </div>
        Campus<span>Care</span>
    </a>

    <div class="nav-right">
        <a href="<%= contextPath %>/">Home</a>

        <a href="<%= contextPath %>/complaints">Student View</a>

        <span class="admin-tag">ADMIN PANEL</span>

        <!-- ADMIN LOGOUT -->
        <a href="<%= contextPath %>/admin/logout"
           class="logout-btn"
           onclick="return confirm('Are you sure you want to logout?');">
            <svg width="16" height="16" viewBox="0 0 24 24"
                 fill="none" stroke="currentColor" stroke-width="2"
                 stroke-linecap="round" stroke-linejoin="round">
                <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
                <polyline points="16 17 21 12 16 7"/>
                <line x1="21" y1="12" x2="9" y2="12"/>
            </svg>
            Logout
        </a>
    </div>

</nav>

<!-- HEADER BANNER -->
<header class="admin-banner">
    <div class="banner-inner">
        <section class="welcome-section">
            <div>
                <div class="eyebrow">CampusCare Administration</div>
                <h1>Complaint Management</h1>
                <p>Monitor campus issues, update resolution statuses, and keep students informed.</p>
            </div>

            <div class="overview-label">
                <span class="live-dot"></span>
                Dashboard Overview
            </div>
        </section>
    </div>
</header>

<main class="container">

    <!-- STATS GRID -->
    <section class="stats-grid">

        <div class="stat-card total">
            <div class="stat-top">
                <span class="stat-name">TOTAL COMPLAINTS</span>
                <span class="stat-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2.2"
                         stroke-linecap="round" stroke-linejoin="round">
                        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                        <polyline points="14 2 14 8 20 8"/>
                        <line x1="16" y1="13" x2="8" y2="13"/>
                        <line x1="16" y1="17" x2="8" y2="17"/>
                    </svg>
                </span>
            </div>
            <h2><c:out value="${complaints.size()}"/></h2>
            <small>All submitted campus issues</small>
        </div>

        <div class="stat-card pending">
            <div class="stat-top">
                <span class="stat-name">PENDING</span>
                <span class="stat-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2.2"
                         stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"/>
                        <polyline points="12 6 12 12 16 14"/>
                    </svg>
                </span>
            </div>
            <h2><c:out value="${pendingCount}"/></h2>
            <small>Awaiting review or action</small>
        </div>

        <div class="stat-card progress">
            <div class="stat-top">
                <span class="stat-name">IN PROGRESS</span>
                <span class="stat-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2.2"
                         stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="23 4 23 10 17 10"/>
                        <path d="M20.49 15a9 9 0 1 1-2.12-9.36L23 10"/>
                    </svg>
                </span>
            </div>
            <h2><c:out value="${progressCount}"/></h2>
            <small>Currently being addressed</small>
        </div>

        <div class="stat-card resolved">
            <div class="stat-top">
                <span class="stat-name">RESOLVED</span>
                <span class="stat-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none"
                         stroke="currentColor" stroke-width="2.2"
                         stroke-linecap="round" stroke-linejoin="round">
                        <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
                        <polyline points="22 4 12 14.01 9 11.01"/>
                    </svg>
                </span>
            </div>
            <h2><c:out value="${resolvedCount}"/></h2>
            <small>Successfully completed</small>
        </div>

    </section>

    <!-- TABLE CARD -->
    <section class="table-card">

        <div class="table-header">
            <div>
                <h2>All Complaints</h2>
                <p>Review submissions, update statuses, or remove resolved entries.</p>
            </div>

            <div class="header-tools">
                <input type="text" id="adminSearch"
                       class="search-input"
                       placeholder="Search ID, title, location..."
                       onkeyup="filterAdminTable()">

                <select id="adminStatusFilter"
                        class="filter-select"
                        onchange="filterAdminTable()">
                    <option value="ALL">All Statuses</option>
                    <option value="Pending">Pending</option>
                    <option value="In Progress">In Progress</option>
                    <option value="Resolved">Resolved</option>
                </select>

                <span class="table-count">
                    <c:out value="${complaints.size()}"/> RECORDS
                </span>
            </div>
        </div>

        <c:choose>
            <c:when test="${not empty complaints}">

                <div class="table-scroll">
                    <table>
                        <thead>
                        <tr>
                            <th>Serial No.</th>
                            <th>Complaint ID</th>
                            <th>Complaint</th>
                            <th>Category</th>
                            <th>Location</th>
                            <th>Priority</th>
                            <th>Current Status</th>
                            <th>Update Status</th>
                            <th>Action</th>
                        </tr>
                        </thead>

                        <tbody>
                        <c:forEach var="complaint"
                                   items="${complaints}"
                                   varStatus="loop">

                            <tr class="admin-row"
                                data-status="<c:out value='${complaint.status}'/>">

                                <td class="serial-number">
                                    <c:out value="${loop.count}"/>
                                </td>

                                <td class="complaint-id">
                                    #<c:out value="${complaint.id}"/>
                                </td>

                                <td class="complaint-title">
                                    <c:out value="${complaint.title}"/>
                                </td>

                                <td>
                                    <span class="category">
                                        <c:out value="${complaint.category}"/>
                                    </span>
                                </td>

                                <td>
                                    <c:out value="${complaint.location}"/>
                                </td>

                                <td>
                                    <span class="priority ${complaint.priority == 'High' ? 'priority-high' : complaint.priority == 'Medium' ? 'priority-medium' : 'priority-low'}">
                                        <c:out value="${complaint.priority}"/>
                                    </span>
                                </td>

                                <td>
                                    <c:choose>
                                        <c:when test="${complaint.status == 'Pending'}">
                                            <span class="status-badge status-pending">Pending</span>
                                        </c:when>

                                        <c:when test="${complaint.status == 'In Progress'}">
                                            <span class="status-badge status-progress">In Progress</span>
                                        </c:when>

                                        <c:when test="${complaint.status == 'Resolved'}">
                                            <span class="status-badge status-resolved">Resolved</span>
                                        </c:when>

                                        <c:otherwise>
                                            <span class="status-badge">
                                                <c:out value="${complaint.status}"/>
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>

                                <td>
                                    <form class="status-form"
                                          action="<%= contextPath %>/admin/complaint/update"
                                          method="post">

                                        <input type="hidden" name="id"
                                               value="${complaint.id}">

                                        <select name="status" class="status-select">
                                            <option value="Pending"
                                                ${complaint.status == 'Pending' ? 'selected' : ''}>
                                                Pending
                                            </option>

                                            <option value="In Progress"
                                                ${complaint.status == 'In Progress' ? 'selected' : ''}>
                                                In Progress
                                            </option>

                                            <option value="Resolved"
                                                ${complaint.status == 'Resolved' ? 'selected' : ''}>
                                                Resolved
                                            </option>
                                        </select>

                                        <button type="submit" class="save-btn">Save</button>
                                    </form>
                                </td>

                                <td>
                                    <form class="delete-form"
                                          action="<%= contextPath %>/admin/complaint/delete"
                                          method="post"
                                          onsubmit="return confirm('Are you sure you want to permanently delete this complaint?');">

                                        <input type="hidden" name="id"
                                               value="${complaint.id}">

                                        <button type="submit" class="delete-btn">
                                            Delete
                                        </button>
                                    </form>
                                </td>

                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

            </c:when>

            <c:otherwise>
                <div class="empty">
                    <div class="empty-icon">
                        <svg width="28" height="28" viewBox="0 0 24 24"
                             fill="none" stroke="currentColor"
                             stroke-width="2.5" stroke-linecap="round"
                             stroke-linejoin="round">
                            <polyline points="20 6 9 17 4 12"/>
                        </svg>
                    </div>
                    <h3>No complaints yet</h3>
                    <p>New campus complaints will appear here when students submit them.</p>
                </div>
            </c:otherwise>
        </c:choose>

    </section>

</main>

<footer class="footer">
    <strong>CampusCare</strong> &middot; Campus Issue Reporting and Tracking System
</footer>

<script>
    function filterAdminTable() {

        const query = document.getElementById("adminSearch")
            .value.toLowerCase().trim();

        const status = document.getElementById("adminStatusFilter").value;

        const rows = document.querySelectorAll("tbody tr.admin-row");

        rows.forEach(row => {

            const text = row.innerText.toLowerCase();
            const rowStatus = row.getAttribute("data-status") || "Pending";

            const matchesQuery = !query || text.includes(query);
            const matchesStatus = status === "ALL" || rowStatus === status;

            row.style.display =
                (matchesQuery && matchesStatus) ? "" : "none";
        });
    }
</script>

</body>
</html>