<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List, model.Learner" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Manage Learners | Iron Lady</title>
            <style>
                :root {
                    --gold: #D4AF37;
                    --dark: #0A0A0A;
                    --glass: rgba(255, 255, 255, 0.05);
                    --text: #F5E6CC;
                }

                body {
                    font-family: 'Inter', system-ui, sans-serif;
                    background: var(--dark);
                    color: white;
                    margin: 0;
                    padding: 0;
                    line-height: 1.6;
                }

                .navbar {
                    padding: 1.5rem 3rem;
                    display: flex;
                    justify-content: space-between;
                    align-items: center;
                    border-bottom: 1px solid rgba(212, 175, 55, 0.2);
                    background: rgba(0, 0, 0, 0.8);
                    backdrop-filter: blur(15px);
                    position: sticky;
                    top: 0;
                    z-index: 1000;
                }

                .navbar h1 {
                    margin: 0;
                    color: var(--gold);
                    font-size: 1.5rem;
                    letter-spacing: 1px;
                    text-transform: uppercase;
                }

                .nav-actions {
                    display: flex;
                    gap: 1rem;
                }

                .btn {
                    padding: 0.8rem 1.5rem;
                    border-radius: 8px;
                    text-decoration: none;
                    font-weight: 600;
                    font-size: 0.9rem;
                    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                    cursor: pointer;
                    display: inline-flex;
                    align-items: center;
                    border: none;
                }

                .btn-gold {
                    background: var(--gold);
                    color: black;
                }

                .btn-gold:hover {
                    background: #B8962E;
                    transform: translateY(-2px);
                    box-shadow: 0 5px 15px rgba(212, 175, 55, 0.3);
                }

                .btn-outline {
                    border: 1px solid var(--gold);
                    color: var(--gold);
                    background: transparent;
                }

                .btn-outline:hover {
                    background: rgba(212, 175, 55, 0.1);
                }

                .container {
                    padding: 4rem 3rem;
                    max-width: 1400px;
                    margin: 0 auto;
                }

                .table-container {
                    background: var(--glass);
                    border-radius: 20px;
                    overflow: hidden;
                    border: 1px solid rgba(212, 175, 55, 0.15);
                    box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
                }

                table {
                    width: 100%;
                    border-collapse: collapse;
                }

                th {
                    background: rgba(212, 175, 55, 0.1);
                    color: var(--gold);
                    font-weight: 600;
                    text-transform: uppercase;
                    font-size: 0.8rem;
                    letter-spacing: 1px;
                    text-align: left;
                    padding: 1.5rem 1.2rem;
                }

                td {
                    padding: 1.2rem;
                    border-bottom: 1px solid rgba(212, 175, 55, 0.05);
                    font-size: 0.95rem;
                }

                tr:last-child td {
                    border-bottom: none;
                }

                tr:hover {
                    background: rgba(255, 255, 255, 0.02);
                }

                .status-badge {
                    padding: 0.4rem 0.8rem;
                    border-radius: 6px;
                    font-size: 0.75rem;
                    font-weight: 700;
                    text-transform: uppercase;
                }

                .status-enrolled {
                    background: rgba(52, 152, 219, 0.15);
                    color: #3498db;
                    border: 1px solid rgba(52, 152, 219, 0.3);
                }

                .status-progress {
                    background: rgba(241, 196, 15, 0.15);
                    color: #f1c40f;
                    border: 1px solid rgba(241, 196, 15, 0.3);
                }

                .status-completed {
                    background: rgba(46, 213, 115, 0.15);
                    color: #2ed573;
                    border: 1px solid rgba(46, 213, 115, 0.3);
                }

                .actions {
                    display: flex;
                    gap: 1rem;
                }

                .actions a {
                    color: var(--text);
                    text-decoration: none;
                    font-size: 0.85rem;
                    font-weight: 500;
                    transition: color 0.2s;
                }

                .actions a:hover {
                    color: var(--gold);
                }

                .actions a.delete {
                    color: #ff4757;
                }

                .actions a.delete:hover {
                    color: #ff6b81;
                }

                .learner-name {
                    font-weight: 600;
                    color: white;
                    display: block;
                }

                .learner-email {
                    font-size: 0.8rem;
                    opacity: 0.6;
                }

                .empty-state {
                    padding: 5rem;
                    text-align: center;
                    color: var(--text);
                    opacity: 0.6;
                }
            </style>
        </head>

        <body>
            <nav class="navbar">
                <h1>Iron Lady - Learner Management</h1>
                <div class="nav-actions">
                    <a href="index.jsp" class="btn btn-outline">Dashboard</a>
                    <a href="learners?action=new" class="btn btn-gold">+ Register Learner</a>
                </div>
            </nav>

            <div class="container">
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Learner Details</th>
                                <th>Exp. Level</th>
                                <th>Enrolled Program</th>
                                <th>Enrolled Date</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% List<Learner> listLearners = (List<Learner>) request.getAttribute("listLearners");
                                    if (listLearners == null || listLearners.isEmpty()) {
                                    %>
                                    <tr>
                                        <td colspan="7" class="empty-state">No learners registered yet.</td>
                                    </tr>
                                    <% } else { for (Learner l : listLearners) { String statusClass="status-enrolled" ;
                                        if ("In Progress".equalsIgnoreCase(l.getEnrollmentStatus()))
                                        statusClass="status-progress" ; else if
                                        ("Completed".equalsIgnoreCase(l.getEnrollmentStatus()))
                                        statusClass="status-completed" ; %>
                                        <tr>
                                            <td><span style="opacity:0.5">#</span>
                                                <%= l.getLearnerId() %>
                                            </td>
                                            <td>
                                                <span class="learner-name">
                                                    <%= l.getName() %>
                                                </span>
                                                <span class="learner-email">
                                                    <%= l.getEmail() %>
                                                </span>
                                            </td>
                                            <td>
                                                <%= l.getExperienceLevel() %>
                                            </td>
                                            <td>
                                                <span style="color: var(--gold); font-weight: 500;">
                                                    <%= l.getProgramName() !=null ? l.getProgramName() : "No Program" %>
                                                </span>
                                            </td>
                                            <td>
                                                <%= l.getEnrolledDate() !=null ? l.getEnrolledDate() : "N/A" %>
                                            </td>
                                            <td>
                                                <span class="status-badge <%= statusClass %>">
                                                    <%= l.getEnrollmentStatus() %>
                                                </span>
                                            </td>
                                            <td class="actions">
                                                <a href="learners?action=edit&id=<%= l.getLearnerId() %>">Edit</a>
                                                <a href="learners?action=delete&id=<%= l.getLearnerId() %>"
                                                    class="delete"
                                                    onclick="return confirm('Remove this learner registration completely?')">Remove</a>
                                            </td>
                                        </tr>
                                        <% } } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </body>

        </html>