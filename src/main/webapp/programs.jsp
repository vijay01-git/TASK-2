<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List, model.Program" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Manage Programs | Iron Lady</title>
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

                .status-active {
                    background: rgba(46, 213, 115, 0.15);
                    color: #2ed573;
                    border: 1px solid rgba(46, 213, 115, 0.3);
                }

                .status-inactive {
                    background: rgba(255, 71, 87, 0.15);
                    color: #ff4757;
                    border: 1px solid rgba(255, 71, 87, 0.3);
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
                <h1>Iron Lady - Program Management</h1>
                <div class="nav-actions">
                    <a href="index.jsp" class="btn btn-outline">Dashboard</a>
                    <a href="programs?action=new" class="btn btn-gold">+ New Program</a>
                </div>
            </nav>

            <div class="container">
                <div class="table-container">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Program Name</th>
                                <th>Duration</th>
                                <th>Fees</th>
                                <th>Start Date</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% List<Program> listPrograms = (List<Program>) request.getAttribute("listPrograms");
                                    if (listPrograms == null || listPrograms.isEmpty()) {
                                    %>
                                    <tr>
                                        <td colspan="7" class="empty-state">No programs found. Start by adding one.</td>
                                    </tr>
                                    <% } else { for (Program p : listPrograms) { String statusClass="Active"
                                        .equalsIgnoreCase(p.getStatus()) ? "status-active" : "status-inactive" ; %>
                                        <tr>
                                            <td><span style="opacity:0.5">#</span>
                                                <%= p.getProgramId() %>
                                            </td>
                                            <td>
                                                <div style="font-weight: 600; color: var(--gold);">
                                                    <%= p.getProgramName() %>
                                                </div>
                                                <div
                                                    style="font-size: 0.8rem; opacity: 0.6; max-width: 300px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;">
                                                    <%= p.getDescription() %>
                                                </div>
                                            </td>
                                            <td>
                                                <%= p.getDuration() %>
                                            </td>
                                            <td style="font-weight: 600;">₹<%= String.format("%,.2f", p.getFees()) %>
                                            </td>
                                            <td>
                                                <%= (p.getStartDate() !=null && !p.getStartDate().isEmpty()) ?
                                                    p.getStartDate() : "TBD" %>
                                            </td>
                                            <td>
                                                <span class="status-badge <%= statusClass %>">
                                                    <%= p.getStatus() %>
                                                </span>
                                            </td>
                                            <td class="actions">
                                                <a href="programs?action=edit&id=<%= p.getProgramId() %>">Edit
                                                    Details</a>
                                                <a href="programs?action=delete&id=<%= p.getProgramId() %>"
                                                    class="delete"
                                                    onclick="return confirm('Archive this program and remove all associated records?')">Archive</a>
                                            </td>
                                        </tr>
                                        <% } } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </body>

        </html>