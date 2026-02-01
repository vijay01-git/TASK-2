<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Iron Lady | Management Dashboard</title>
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
                overflow: hidden;
            }

            .dashboard-container {
                text-align: center;
                z-index: 1;
            }

            .logo-area h1 {
                font-size: 3.5rem;
                color: var(--gold);
                margin: 0;
                letter-spacing: 4px;
                text-transform: uppercase;
                font-weight: 800;
                text-shadow: 0 10px 30px rgba(212, 175, 55, 0.3);
            }

            .logo-area p {
                color: var(--text-gold);
                font-size: 1.1rem;
                letter-spacing: 2px;
                opacity: 0.8;
                margin-top: 0.5rem;
            }

            .card-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 2rem;
                margin-top: 4rem;
                max-width: 900px;
            }

            .nav-card {
                background: var(--glass);
                padding: 3rem;
                border-radius: 24px;
                border: 1px solid rgba(212, 175, 55, 0.2);
                text-decoration: none;
                color: white;
                transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
                backdrop-filter: blur(10px);
                position: relative;
                overflow: hidden;
            }

            .nav-card:hover {
                transform: translateY(-10px);
                background: rgba(255, 255, 255, 0.08);
                border-color: var(--gold);
                box-shadow: 0 20px 50px rgba(212, 175, 55, 0.15);
            }

            .nav-card h3 {
                font-size: 1.5rem;
                color: var(--gold);
                margin-bottom: 0.5rem;
            }

            .nav-card p {
                font-size: 0.9rem;
                opacity: 0.7;
                line-height: 1.5;
            }

            .icon-circle {
                width: 60px;
                height: 60px;
                background: rgba(212, 175, 55, 0.1);
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0 auto 1.5rem;
                color: var(--gold);
                font-size: 1.5rem;
                border: 1px solid rgba(212, 175, 55, 0.3);
            }

            /* Decorative Background Elements */
            .bg-glow {
                position: absolute;
                width: 600px;
                height: 600px;
                background: radial-gradient(circle, rgba(212, 175, 55, 0.05) 0%, transparent 70%);
                border-radius: 50%;
                top: 50%;
                left: 50%;
                transform: translate(-50%, -50%);
                z-index: 0;
                pointer-events: none;
            }
        </style>
    </head>

    <body>
        <div class="bg-glow"></div>

        <div class="dashboard-container">
            <div class="logo-area">
                <h1>IRON LADY</h1>
                <p>Operation & Management System</p>
            </div>

            <div class="card-grid">
                <a href="programs" class="nav-card">
                    <div class="icon-circle">📜</div>
                    <h3>Program Directory</h3>
                    <p>Manage curriculum, pricing, and lifecycle of Iron Lady training modules.</p>
                </a>

                <a href="learners" class="nav-card">
                    <div class="icon-circle">👩‍🎓</div>
                    <h3>Learner Database</h3>
                    <p>Track enrollments, progress, and professional outcomes of your community.</p>
                </a>
            </div>

            <div style="margin-top: 4rem; opacity: 0.4; font-size: 0.8rem; letter-spacing: 1px;">
                &copy; 2026 IRON LADY | INTERNAL SECURE ACCESS
            </div>
        </div>
    </body>

    </html>