<%@ page import="java.util.*, com.siva.pojo.Student" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Intelligence Portal</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --sidebar-bg: #0f172a;
            --accent-color: #6366f1;
            --glass-bg: rgba(255, 255, 255, 0.95);
        }

        body {
            font-family: 'Inter', sans-serif;
            background: #f1f5f9;
            color: #1e293b;
            min-height: 100vh;
        }

        /* Sidebar Navigation */
        .sidebar {
            background: var(--sidebar-bg);
            min-height: 100vh;
            color: white;
            padding: 2rem 1rem;
            position: fixed;
            width: 240px;
        }

        .nav-link {
            color: #94a3b8;
            padding: 12px 15px;
            border-radius: 8px;
            margin-bottom: 5px;
            transition: 0.3s;
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .nav-link:hover, .nav-link.active {
            background: var(--accent-color);
            color: white;
        }

        /* Main Content Area */
        .main-content {
            margin-left: 240px;
            padding: 2rem;
        }

        /* Modern Top Bar */
        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
        }

        /* Table Card Container */
        .data-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.05);
            border: 1px solid #e2e8f0;
            overflow: hidden;
        }

        .card-header-custom {
            padding: 1.5rem;
            border-bottom: 1px solid #f1f5f9;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        /* Modern Table Styling */
        .table {
            margin-bottom: 0;
        }

        .table thead th {
            background: #f8fafc;
            color: #64748b;
            text-transform: uppercase;
            font-size: 11px;
            letter-spacing: 1px;
            padding: 1rem 1.5rem;
            border-bottom: 2px solid #f1f5f9;
        }

        .table tbody td {
            padding: 1.2rem 1.5rem;
            vertical-align: middle;
            border-bottom: 1px solid #f1f5f9;
            font-size: 14px;
        }

        /* Profile Initial Circle */
        .avatar-circle {
            width: 35px;
            height: 35px;
            background: #e0e7ff;
            color: #4338ca;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 12px;
        }

        /* Action Buttons */
        .btn-action {
            width: 32px;
            height: 32px;
            border-radius: 6px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: 0.2s;
            border: none;
        }

        .btn-edit { background: #eff6ff; color: #2563eb; margin-right: 5px; }
        .btn-edit:hover { background: #2563eb; color: white; }
        
        .btn-delete { background: #fef2f2; color: #dc2626; }
        .btn-delete:hover { background: #dc2626; color: white; }

        .btn-create {
            background: var(--accent-color);
            color: white;
            border-radius: 10px;
            padding: 10px 20px;
            font-weight: 600;
            box-shadow: 0 4px 12px rgba(99, 102, 241, 0.3);
            text-decoration: none;
        }
    </style>
</head>
<body>

    <div class="sidebar">
        <h4 class="px-3 mb-5 fw-bold text-white"><i class="bi bi-grid-fill me-2"></i>EduSync</h4>
        <nav>
            <a href="#" class="nav-link"><i class="bi bi-speedometer2"></i> Overview</a>
            <a href="#" class="nav-link active"><i class="bi bi-people"></i> Students</a>
            <a href="#" class="nav-link"><i class="bi bi-calendar-event"></i> Schedule</a>
            <div style="margin-top: 250px;"></div>
            <a href="AdminLogin.jsp" class="nav-link text-danger"><i class="bi bi-box-arrow-left"></i> Logout</a>
        </nav>
    </div>

    <div class="main-content">
        
        <div class="top-bar">
            <div>
                <h2 class="fw-bold mb-0">Students Database</h2>
                <p class="text-muted small">Manage enrollment and student profiles</p>
            </div>
            <a href="#" class="btn-create">
                <i class="bi bi-plus-lg me-2"></i> Register Student
            </a>
        </div>

        <div class="data-card">
            <div class="card-header-custom">
                <div class="input-group w-25">
                    <span class="input-group-text bg-transparent border-end-0"><i class="bi bi-search text-muted"></i></span>
                    <input type="text" class="form-control border-start-0 ps-0 shadow-none" placeholder="Search records...">
                </div>
                <div class="text-muted small">
                    Showing <%= (request.getAttribute("students") != null) ? ((List)request.getAttribute("students")).size() : 0 %> active entries
                </div>
            </div>

            <div class="table-responsive">
                <table class="table">
                    <thead>
                        <tr>
                            <th>Student</th>
                            <th>Identity</th>
                            <th>Contact Info</th>
                            <th>Details</th>
                            <th class="text-end">Management</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                        List<Student> users = (List<Student>) request.getAttribute("students");
                        if (users != null && !users.isEmpty()) {
                            for (Student u : users) {
                                // Extract first letter for avatar
                                String initial = (u.getName() != null && !u.getName().isEmpty()) ? u.getName().substring(0, 1) : "?";
                        %>
                        <tr>
                            <td>
                                <div class="d-flex align-items-center gap-3">
                                    <div class="avatar-circle"><%= initial %></div>
                                    <div>
                                        <div class="fw-bold"><%= u.getName() %></div>
                                        <div class="text-muted" style="font-size: 12px;"><%= u.getCourse() %></div>
                                    </div>
                                </div>
                            </td>
                            <td>
                                <span class="badge bg-light text-dark border"><%= u.getId() %></span>
                            </td>
                            <td>
                                <div><%= u.getEmail() %></div>
                                <div class="text-muted small"><%= u.getMobile() %></div>
                            </td>
                            <td>
                                <div class="small"><b>DOB:</b> <%= u.getDOB() %></div>
                                <div class="small"><b>Loc:</b> <%= u.getAddress() %></div>
                            </td>
                            <td class="text-end">
                                <a href="EditStudentServlet?id=<%=u.getId()%>" class="btn-action btn-edit text-decoration-none">
                                    <i class="bi bi-pencil"></i>
                                </a>
                                <a href="DeleteStudentServlet?id=<%=u.getId()%>" 
                                   class="btn-action btn-delete text-decoration-none"
                                   onclick="return confirm('Remove student record?');">
                                    <i class="bi bi-trash3"></i>
                                </a>
                            </td>
                        </tr>
                        <%
                            }
                        } else {
                        %>
                        <tr>
                            <td colspan="5" class="text-center py-5 text-muted">No student records found in the database.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

</body>
</html>