
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaints | CampusCare</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Outfit:wght@500;600;700;800&display=swap" rel="stylesheet">

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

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

        a { text-decoration: none; }

        nav {
            height: 78px;
            background: rgba(255,255,255,.9);
            padding: 0 8%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid var(--border-light);
            position: sticky;
            top: 0;
            z-index: 100;
            backdrop-filter: blur(14px);
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 11px;
            font-family: 'Outfit', sans-serif;
            font-size: 24px;
            font-weight: 800;
            color: var(--dark);
        }

        .logo-icon {
            width: 38px;
            height: 38px;
            border-radius: 11px;
            background: linear-gradient(135deg,var(--primary),var(--accent));
            display: grid;
            place-items: center;
            color: white;
        }

        .logo span { color: var(--primary); }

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
        }

        .back-link:hover {
            color: var(--primary);
            background: #eff6ff;
        }

        .page-header {
            background:
                radial-gradient(circle at 85% 20%,rgba(56,189,248,.22),transparent 35%),
                linear-gradient(135deg,#0b132b 0%,#16264c 60%,#193b7a 100%);
            color: white;
            padding: 54px 8% 92px;
        }

        .header-inner {
            max-width: 1240px;
            margin: 0 auto;
        }

        .breadcrumb {
            display: inline-flex;
            gap: 8px;
            font-size: 12px;
            font-weight: 700;
            letter-spacing: 1px;
            color: #93c5fd;
            background: rgba(255,255,255,.08);
            padding: 6px 14px;
            border-radius: 30px;
            margin-bottom: 16px;
        }

        .page-header h1 {
            font-family: 'Outfit', sans-serif;
            font-size: clamp(28px,4vw,38px);
            margin-bottom: 10px;
        }

        .subtitle { color: #cbd5e1; font-size: 15.5px; }

        .container {
            max-width: 1240px;
            width: 100%;
            margin: -50px auto 56px;
            padding: 0 24px;
            position: relative;
            flex: 1;
        }

        .top-row {
            background: white;
            border: 1px solid var(--border-light);
            border-radius: 18px;
            padding: 22px 26px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            margin-bottom: 24px;
            box-shadow: 0 12px 32px rgba(15,23,42,.06);
            flex-wrap: wrap;
        }

        .top-row h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 20px;
            color: var(--dark);
        }

        .top-row p {
            font-size: 13.5px;
            color: var(--text-muted);
            margin-top: 3px;
        }

        .add-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: var(--primary);
            color: white;
            padding: 12px 20px;
            border-radius: 11px;
            font-size: 14px;
            font-weight: 700;
            transition: .2s;
        }

        .add-btn:hover {
            background: var(--primary-hover);
            transform: translateY(-2px);
        }

        .table-card {
            background: white;
            border: 1px solid var(--border-light);
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 14px 36px rgba(15,23,42,.05);
        }

        .table-top {
            padding: 20px 26px;
            border-bottom: 1px solid var(--border-light);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            flex-wrap: wrap;
        }

        .table-title-group {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .table-top h3 {
            font-family: 'Outfit', sans-serif;
            font-size: 17px;
        }

        .table-top span.note {
            font-size: 12.5px;
            color: var(--text-muted);
            background: #f8fafc;
            border: 1px solid var(--border-light);
            padding: 4px 10px;
            border-radius: 20px;
        }

        .controls {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .search-box { position: relative; }

        .search-box svg {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
        }

        .search-box input {
            padding: 9px 14px 9px 36px;
            border: 1.5px solid var(--border-light);
            border-radius: 10px;
            font-family: inherit;
            font-size: 13.5px;
            width: 230px;
            outline: none;
        }

        .search-box input:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(37,99,235,.1);
        }

        .filter-select {
            padding: 9px 32px 9px 12px;
            border: 1.5px solid var(--border-light);
            border-radius: 10px;
            font-family: inherit;
            font-size: 13.5px;
            font-weight: 600;
            cursor: pointer;
            background: #f8fafc;
        }

        .table-wrapper { overflow-x: auto; }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1160px;
        }

        th {
            background: #f8fafc;
            color: #64748b;
            text-align: left;
            padding: 15px 18px;
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .7px;
            border-bottom: 1px solid var(--border-light);
            white-space: nowrap;
        }

        td {
            padding: 17px 18px;
            font-size: 13.5px;
            border-top: 1px solid #f1f5f9;
            color: #475569;
            vertical-align: middle;
        }

        tbody tr:hover { background: #f8fbff; }

        .serial-number {
            color: #64748b;
            font-weight: 700;
            white-space: nowrap;
        }

        .complaint-id {
            color: var(--primary);
            font-family: 'Outfit', sans-serif;
            font-weight: 800;
            font-size: 14px;
            white-space: nowrap;
            background: #eff6ff;
            border-radius: 8px;
            padding: 6px 10px;
            display: inline-block;
        }

        .complaint-title { color: var(--dark); font-weight: 700; }

        .category-pill {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 8px;
            background: #f1f5f9;
            color: #334155;
            font-size: 12.5px;
            font-weight: 600;
        }

        .location-cell {
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .desc-cell {
            max-width: 250px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            color: var(--text-muted);
        }

        .badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }

        .badge-dot {
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
        }

        .high { background: #fef2f2; color: #dc2626; border: 1px solid #fecaca; }
        .medium { background: #fffbeb; color: #d97706; border: 1px solid #fde68a; }
        .low { background: #ecfdf5; color: #059669; border: 1px solid #a7f3d0; }
        .pending { background: #fffbeb; color: #d97706; border: 1px solid #fde68a; }
        .progress { background: #eff6ff; color: #2563eb; border: 1px solid #bfdbfe; }
        .resolved { background: #ecfdf5; color: #059669; border: 1px solid #a7f3d0; }

        .delete-form { margin: 0; }

        .delete-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            padding: 8px 12px;
            border: 1px solid #fecaca;
            border-radius: 9px;
            background: #fef2f2;
            color: #dc2626;
            font-family: inherit;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: all .2s ease;
            white-space: nowrap;
        }

        .delete-btn:hover {
            background: #dc2626;
            border-color: #dc2626;
            color: white;
            transform: translateY(-1px);
        }

        .empty {
            text-align: center;
            padding: 68px 24px;
            color: var(--text-muted);
        }

        .empty-icon {
            width: 56px;
            height: 56px;
            border-radius: 16px;
            background: #eff6ff;
            color: var(--primary);
            display: grid;
            place-items: center;
            margin: 0 auto 16px;
        }

        .empty h3 {
            font-family: 'Outfit', sans-serif;
            font-size: 20px;
            color: var(--dark);
            margin-bottom: 6px;
        }

        .empty p { font-size: 14px; }

        .empty a {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 20px;
            background: var(--primary);
            color: white;
            padding: 11px 20px;
            border-radius: 10px;
            font-size: 13.5px;
            font-weight: 700;
        }

        footer {
            text-align: center;
            padding: 28px 20px;
            color: var(--text-muted);
            font-size: 13px;
            border-top: 1px solid var(--border-light);
            background: white;
        }

        @media (max-width: 680px) {
            nav { padding: 0 5%; height: 70px; }
            .logo { font-size: 21px; }
            .page-header { padding: 40px 6% 80px; }
            .container { padding: 0 14px; }
            .search-box input { width: 100%; }
            .controls { width: 100%; }
            .search-box { flex: 1; }
        }
    </style>
</head>

<body>

<nav>
    <a href="${pageContext.request.contextPath}/" class="logo">
        <div class="logo-icon">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                <path d="M12 2L14.8 9.2L22 12L14.8 14.8L12 22L9.2 14.8L2 12L9.2 9.2L12 2Z"/>
            </svg>
        </div>
        Campus<span>Care</span>
    </a>

    <a href="${pageContext.request.contextPath}/" class="back-link">
        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
            <line x1="19" y1="12" x2="5" y2="12"/>
            <polyline points="12 19 5 12 12 5"/>
        </svg>
        Back to Home
    </a>
</nav>

<section class="page-header">
    <div class="header-inner">
        <div class="breadcrumb">
            <span>Home</span>
            <span>/</span>
            <span>Complaint Management</span>
        </div>

        <h1>Campus Complaints</h1>
        <p class="subtitle">
            View and monitor reported campus issues, check priority levels, and track resolution status.
        </p>
    </div>
</section>

<div class="container">

    <div class="top-row">
        <div>
            <h2>Complaint Records</h2>
            <p>All submitted campus complaints are listed below.</p>
        </div>

        <a href="${pageContext.request.contextPath}/complaint/new" class="add-btn">
            + Report New Issue
        </a>
    </div>

    <div class="table-card">

        <div class="table-top">
            <div class="table-title-group">
                <h3>All Complaints</h3>
                <span class="note">Latest submissions appear first</span>
            </div>

            <div class="controls">
                <div class="search-box">
                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2">
                        <circle cx="11" cy="11" r="8"/>
                        <line x1="21" y1="21" x2="16.65" y2="16.65"/>
                    </svg>
                    <input type="text" id="searchInput"
                           placeholder="Search title, location, or ID..."
                           onkeyup="filterComplaints()">
                </div>

                <select id="statusFilter" class="filter-select" onchange="filterComplaints()">
                    <option value="ALL">All Statuses</option>
                    <option value="Pending">Pending</option>
                    <option value="In Progress">In Progress</option>
                    <option value="Resolved">Resolved</option>
                </select>
            </div>
        </div>

        <div class="table-wrapper">
            <table id="complaintsTable">
                <thead>
                <tr>
                    <th>Sr. No.</th>
                    <th>Complaint ID</th>
                    <th>Complaint</th>
                    <th>Category</th>
                    <th>Location</th>
                    <th>Priority</th>
                    <th>Description</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach var="complaint" items="${complaints}" varStatus="loop">
                    <tr class="complaint-row"
                        data-status="<c:out value='${complaint.status}'/>">

                        <td class="serial-number">
                            <c:out value="${loop.count}"/>
                        </td>

                        <td>
                            <span class="complaint-id">
                                #<c:out value="${complaint.id}"/>
                            </span>
                        </td>

                        <td class="complaint-title">
                            <c:out value="${complaint.title}"/>
                        </td>

                        <td>
                            <span class="category-pill">
                                <c:out value="${complaint.category}"/>
                            </span>
                        </td>

                        <td>
                            <span class="location-cell">
                                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#64748b" stroke-width="2.2">
                                    <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                                    <circle cx="12" cy="10" r="3"/>
                                </svg>
                                <c:out value="${complaint.location}"/>
                            </span>
                        </td>

                        <td>
                            <c:choose>
                                <c:when test="${complaint.priority == 'High'}">
                                    <span class="badge high"><span class="badge-dot"></span>High</span>
                                </c:when>
                                <c:when test="${complaint.priority == 'Medium'}">
                                    <span class="badge medium"><span class="badge-dot"></span>Medium</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge low"><span class="badge-dot"></span>Low</span>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        <td class="desc-cell"
                            title="<c:out value='${complaint.description}'/>">
                            <c:out value="${complaint.description}"/>
                        </td>

                        <td>
                            <c:choose>
                                <c:when test="${complaint.status == 'Resolved'}">
                                    <span class="badge resolved"><span class="badge-dot"></span>Resolved</span>
                                </c:when>
                                <c:when test="${complaint.status == 'In Progress'}">
                                    <span class="badge progress"><span class="badge-dot"></span>In Progress</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge pending"><span class="badge-dot"></span>Pending</span>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        <td>
                            <!-- Student View uses student delete route -->
                            <form class="delete-form"
                                  action="${pageContext.request.contextPath}/complaint/delete"
                                  method="post"
                                  onsubmit="return confirm('Are you sure you want to delete this complaint? This action cannot be undone.');">

                                <input type="hidden" name="id" value="<c:out value='${complaint.id}'/>">

                                <button type="submit" class="delete-btn">
                                    <svg width="14" height="14" viewBox="0 0 24 24"
                                         fill="none" stroke="currentColor" stroke-width="2"
                                         stroke-linecap="round" stroke-linejoin="round">
                                        <polyline points="3 6 5 6 21 6"/>
                                        <path d="M19 6l-1 14H6L5 6"/>
                                        <path d="M10 11v6M14 11v6"/>
                                        <path d="M9 6V4h6v2"/>
                                    </svg>
                                    Delete
                                </button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty complaints}">
                    <tr>
                        <td colspan="9">
                            <div class="empty">
                                <div class="empty-icon">
                                    <svg width="26" height="26" viewBox="0 0 24 24"
                                         fill="none" stroke="currentColor" stroke-width="2">
                                        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                                        <polyline points="14 2 14 8 20 8"/>
                                    </svg>
                                </div>

                                <h3>No complaints yet</h3>
                                <p>There are no campus complaints to display right now.</p>

                                <a href="${pageContext.request.contextPath}/complaint/new">
                                    + Submit First Complaint
                                </a>
                            </div>
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<footer>
    <strong>CampusCare</strong> &copy; 2026 &mdash;
    Campus Issue Reporting and Tracking System
</footer>

<script>
    function filterComplaints() {
        const query = document.getElementById("searchInput").value.toLowerCase().trim();
        const status = document.getElementById("statusFilter").value;
        const rows = document.querySelectorAll("tbody tr.complaint-row");

        rows.forEach(row => {
            const text = row.innerText.toLowerCase();
            const rowStatus = row.getAttribute("data-status") || "Pending";

            const matchesQuery = !query || text.includes(query);
            const matchesStatus = status === "ALL" || rowStatus === status;

            row.style.display = (matchesQuery && matchesStatus) ? "" : "none";
        });
    }
</script>

</body>
</html>