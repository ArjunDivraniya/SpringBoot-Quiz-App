<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - Online Quiz System</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <nav class="navbar">
        <div class="navbar-container">
            <a href="/user/dashboard" class="navbar-brand">QuizMaster</a>
            <div class="nav-links">
                <div class="dropdown">
                    <div class="dropdown-toggle">
                        <span style="background: var(--primary-gradient); color: white; width: 32px; height: 32px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 14px;">
                            ${not empty user ? user.username.substring(0,1).toUpperCase() : 'U'}
                        </span>
                        <span>${not empty user ? user.username : 'Account'}</span>
                    </div>
                    <div class="dropdown-menu">
                        <a href="/user/dashboard" class="dropdown-item">🏠 Dashboard</a>
                        <a href="#" class="dropdown-item">👤 Profile</a>
                        <div class="dropdown-divider"></div>
                        <a href="/logout" class="dropdown-item" style="color: var(--error-color);">🚪 Logout</a>
                    </div>
                </div>
            </div>
        </div>
    </nav>

    <div class="container">
        <header style="margin-bottom: 60px; display: flex; justify-content: space-between; align-items: flex-end;">
            <div>
                <span style="background: #FFE8D6; color: var(--primary-color); padding: 6px 16px; border-radius: 50px; font-size: 13px; font-weight: 800; text-transform: uppercase; margin-bottom: 16px; display: inline-block;">Welcome Back</span>
                <h1 style="font-size: 48px; margin-bottom: 8px; letter-spacing: -2px;">Hello, ${not empty user ? user.username : 'Explorer'}! 👋</h1>
                <p style="color: var(--text-secondary); font-size: 18px; font-weight: 500;">Your learning journey continues here.</p>
            </div>
            <div style="text-align: right; background: white; padding: 20px; border-radius: var(--radius-md); box-shadow: var(--shadow-soft);">
                <p style="color: var(--primary-color); font-weight: 800; font-size: 12px; text-transform: uppercase; margin-bottom: 4px;">Global Rank</p>
                <p style="font-size: 24px; font-weight: 800; margin: 0;">#124</p>
                <p style="font-size: 12px; color: var(--text-secondary); margin-top: 4px;">Top 5% this week</p>
            </div>
        </header>

        <section>
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 32px;">
                <h2 style="font-size: 28px; margin: 0;">Daily Challenges</h2>
                <span style="color: var(--text-secondary); font-weight: 600;">${quizzes.size()} Quizzes Found</span>
            </div>
            
            <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(340px, 1fr)); gap: 32px;">
                <c:forEach var="quiz" items="${quizzes}">
                    <a href="/user/quiz/attempt/${quiz.id}" class="card quiz-card" style="padding: 32px; text-decoration: none;">
                        <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 24px;">
                            <div style="background: var(--bg-color); color: var(--primary-color); width: 56px; height: 56px; border-radius: 16px; display: flex; align-items: center; justify-content: center; font-size: 28px; border: 1px solid rgba(255, 122, 0, 0.1);">
                                📝
                            </div>
                            <span style="background: #FFF8E1; color: #FFA000; padding: 6px 14px; border-radius: 50px; font-size: 12px; font-weight: 800; border: 1px solid rgba(255, 160, 0, 0.2);">
                                ${quiz.questions.size()} Questions
                            </span>
                        </div>
                        <h3 style="font-size: 24px; margin-bottom: 12px; line-height: 1.2;">${quiz.title}</h3>
                        <p style="color: var(--text-secondary); font-size: 15px; margin-bottom: 32px; line-height: 1.6;">${quiz.description}</p>
                        <div style="display: flex; align-items: center; gap: 8px; font-weight: 800; color: var(--primary-color); font-size: 14px; text-transform: uppercase; letter-spacing: 0.5px;">
                            Start Journey <span style="transform: translateX(0); transition: transform 0.2s;">→</span>
                        </div>
                    </a>
                </c:forEach>
            </div>
        </section>

        <c:if test="${not empty results}">
            <section style="margin-top: 80px;">
                <h2 style="margin-bottom: 30px;">Your Hall of Fame 🏆</h2>
                <div class="card" style="padding: 0; overflow: hidden;">
                    <table style="width: 100%; border-collapse: collapse;">
                        <thead style="background: rgba(255,255,255,0.03);">
                            <tr>
                                <th style="padding: 20px; text-align: left;">Quiz Path</th>
                                <th style="padding: 20px; text-align: left;">Score Mastery</th>
                                <th style="padding: 20px; text-align: left;">Date</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="result" items="${results}">
                                <tr style="border-top: 1px solid rgba(255,255,255,0.05);">
                                    <td style="padding: 20px; font-weight: 600;">${result.quiz.title}</td>
                                    <td style="padding: 20px;">
                                        <div style="display: flex; align-items: center; gap: 10px;">
                                            <div style="flex-grow: 1; height: 6px; background: rgba(255,255,255,0.1); border-radius: 10px; max-width: 100px;">
                                                <div style="height: 100%; border-radius: 10px; background: var(--secondary-color); width: ${result.score * 100 / result.quiz.questions.size()}%"></div>
                                            </div>
                                            <span style="font-weight: 800; color: var(--secondary-color);">${result.score}/${result.quiz.questions.size()}</span>
                                        </div>
                                    </td>
                                    <td style="padding: 20px; color: var(--text-secondary); font-size: 14px;">${result.attemptedAt}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </section>
        </c:if>
    </div>
</body>
</html>
