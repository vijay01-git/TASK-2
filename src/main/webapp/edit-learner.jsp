<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List, model.Program, model.Learner" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Edit Learner | Iron Lady</title>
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
            <% Learner learner=(Learner) request.getAttribute("learner"); List<Program> listPrograms = (List<Program>)
                    request.getAttribute("listPrograms");
                    %>
                    <div class="form-card">
                        <h2>Update Learner</h2>
                        <form action="learners" method="post">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="id" value="<%= learner.getLearnerId() %>">

                            <div class="form-group">
                                <label>Full Name</label>
                                <input type="text" name="name" value="<%= learner.getName() %>" required>
                            </div>

                            <div class="form-group">
                                <label>Email Address</label>
                                <input type="email" name="email" value="<%= learner.getEmail() %>" required>
                            </div>

                            <div class="form-group">
                                <label>Experience Level</label>
                                <input type="text" name="experienceLevel" value="<%= learner.getExperienceLevel() %>"
                                    required>
                            </div>

                            <div class="form-group">
                                <label>Enroll in Program</label>
                                <select name="enrolledProgram" required>
                                    <% if(listPrograms !=null) { for(Program p : listPrograms) { %>
                                        <option value="<%= p.getProgramId() %>"
                                            <%=(p.getProgramId()==learner.getEnrolledProgram()) ? "selected" : "" %>>
                                            <%= p.getProgramName() %>
                                        </option>
                                        <% } } %>
                                </select>
                            </div>

                            <div class="form-group">
                                <label>Enrollment Date</label>
                                <input type="date" name="enrolledDate" value="<%= learner.getEnrolledDate() %>"
                                    required>
                            </div>

                            <div class="form-group">
                                <label>Enrollment Status</label>
                                <select name="enrollmentStatus">
                                    <option value="Enrolled" <%="Enrolled"
                                        .equalsIgnoreCase(learner.getEnrollmentStatus()) ? "selected" : "" %>>Enrolled
                                    </option>
                                    <option value="In Progress" <%="In Progress"
                                        .equalsIgnoreCase(learner.getEnrollmentStatus()) ? "selected" : "" %>>In
                                        Progress</option>
                                    <option value="Completed" <%="Completed"
                                        .equalsIgnoreCase(learner.getEnrollmentStatus()) ? "selected" : "" %>>Completed
                                    </option>
                                </select>
                            </div>

                            <button type="submit" class="btn-submit">Save Selection</button>
                            <a href="learners" class="btn-cancel">Cancel and Return</a>
                        </form>
                    </div>
        </body>

        </html>