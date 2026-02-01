<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List, model.Program" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Register Learner | Iron Lady</title>
            <style>
                :root {
                    --gold: #D4AF37;
                    --dark: #0A0A0A;
                    --glass: rgba(255, 255, 255, 0.05);
                    --text-gold: #F5E6CC;
                }

                body {
                    font-family: 'Inter', system-ui, sans-serif;
                    background: var(--dark);
                    color: white;
                    margin: 0;
                    display: flex;
                    align-items: center;
                    justify-content: center;
                    min-height: 100vh;
                    background: radial-gradient(circle at center, #1a1a1a 0%, #0a0a0a 100%);
                }

                .form-card {
                    background: var(--glass);
                    padding: 3.5rem;
                    border-radius: 24px;
                    width: 100%;
                    max-width: 550px;
                    border: 1px solid rgba(212, 175, 55, 0.2);
                    backdrop-filter: blur(20px);
                    box-shadow: 0 40px 100px rgba(0, 0, 0, 0.6);
                }

                h2 {
                    color: var(--gold);
                    margin-top: 0;
                    text-align: center;
                    font-size: 2rem;
                    margin-bottom: 2rem;
                    letter-spacing: 1px;
                }

                .form-group {
                    margin-bottom: 1.5rem;
                }

                label {
                    display: block;
                    margin-bottom: 0.6rem;
                    color: var(--text-gold);
                    font-size: 0.85rem;
                    font-weight: 600;
                    text-transform: uppercase;
                }

                input,
                select,
                textarea {
                    width: 100%;
                    padding: 1rem;
                    background: rgba(255, 255, 255, 0.03);
                    border: 1px solid rgba(212, 175, 55, 0.2);
                    border-radius: 12px;
                    color: white;
                    box-sizing: border-box;
                    outline: none;
                    transition: all 0.3s;
                    font-size: 1rem;
                }

                input:focus,
                select:focus,
                textarea:focus {
                    border-color: var(--gold);
                    background: rgba(255, 255, 255, 0.06);
                    box-shadow: 0 0 0 4px rgba(212, 175, 55, 0.1);
                }

                .btn-submit {
                    width: 100%;
                    padding: 1.2rem;
                    background: var(--gold);
                    color: black;
                    border: none;
                    border-radius: 12px;
                    font-weight: 700;
                    font-size: 1rem;
                    cursor: pointer;
                    margin-top: 1rem;
                    transition: all 0.3s;
                    text-transform: uppercase;
                }

                .btn-submit:hover {
                    background: #B8962E;
                    transform: translateY(-2px);
                }

                .btn-cancel {
                    display: block;
                    text-align: center;
                    margin-top: 1.5rem;
                    color: var(--text-gold);
                    text-decoration: none;
                    font-size: 0.9rem;
                    opacity: 0.7;
                }

                .btn-cancel:hover {
                    opacity: 1;
                    text-decoration: underline;
                }
            </style>
        </head>

        <body>
            <div class="form-card">
                <h2>Register Learner</h2>
                <form action="learners" method="post">
                    <input type="hidden" name="action" value="insert">

                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="name" required placeholder="e.g. Jane Doe">
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email" name="email" required placeholder="jane.doe@example.com">
                    </div>

                    <div class="form-group">
                        <label>Experience Level</label>
                        <input type="text" name="experienceLevel" required placeholder="e.g. Intermediate, 3 Years">
                    </div>

                    <div class="form-group">
                        <label>Enroll in Program</label>
                        <select name="enrolledProgram" required>
                            <option value="" disabled selected>Select an Active Program</option>
                            <% List<Program> listPrograms = (List<Program>) request.getAttribute("listPrograms");
                                    if(listPrograms != null) {
                                    for(Program p : listPrograms) {
                                    %>
                                    <option value="<%= p.getProgramId() %>">
                                        <%= p.getProgramName() %>
                                    </option>
                                    <% } } %>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Enrollment Date</label>
                        <input type="date" name="enrolledDate" required>
                    </div>

                    <div class="form-group">
                        <label>Initial Status</label>
                        <select name="enrollmentStatus">
                            <option value="Enrolled">Confirmed Enrollment</option>
                            <option value="In Progress">Actively Learning</option>
                            <option value="Completed">Program Graduate</option>
                        </select>
                    </div>

                    <button type="submit" class="btn-submit">Finalize Registration</button>
                    <a href="learners" class="btn-cancel">Return to Directory</a>
                </form>
            </div>
        </body>

        </html>