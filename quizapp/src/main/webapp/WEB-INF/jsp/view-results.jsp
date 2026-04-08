<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Results - Online Quiz System</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <nav class="navbar">
        <div class="navbar-container">
            <a href="/admin/dashboard" class="navbar-brand">QuizMaster Admin</a>
            <div class="nav-links">
                <div class="dropdown">
                    <div class="dropdown-toggle">
                        <span style="background: var(--primary-gradient); color: white; width: 32px; height: 32px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 14px;">
                            A
                        </span>
                        <span>Admin Panel</span>
                    </div>
                    <div class="dropdown-menu">
                        <a href="/admin/dashboard" class="dropdown-item">📊 Management</a>
                        <a href="/admin/results" class="dropdown-item">📈 Performance</a>
                        <div class="dropdown-divider"></div>
                        <a href="/logout" class="dropdown-item" style="color: var(--error-color);">🚪 Logout</a>
                    </div>
                </div>
            </div>
        </div>
    </nav>

    <div class="container">
        <div style="margin-bottom: 60px; display: flex; justify-content: space-between; align-items: flex-end;">
            <div>
                <span class="badge" style="margin-bottom: 16px;">Global Analytics</span>
                <h1 style="font-size: 42px; margin-bottom: 8px; letter-spacing: -1.5px;">Performance Records</h1>
                <p style="color: var(--text-secondary); font-size: 18px;">Monitor all quiz attempts and scores across the platform</p>
            </div>
            <div style="text-align: right; background: white; padding: 20px; border-radius: var(--radius-md); box-shadow: var(--shadow-soft); min-width: 200px;">
                <p style="color: var(--primary-color); font-weight: 800; font-size: 12px; text-transform: uppercase; margin-bottom: 4px;">Total Engagement</p>
                <p style="font-size: 24px; font-weight: 800; margin: 0;">${results.size()} Attempts</p>
            </div>
        </div>

        <div class="card" style="padding: 0; overflow: hidden;">
            <table style="width: 100%; border-collapse: collapse;">
                <thead style="background: #F9FAFB;">
                    <tr>
                        <th style="padding: 16px 24px; text-align: left; font-size: 13px; text-transform: uppercase; color: var(--text-secondary);">User</th>
                        <th style="padding: 16px 24px; text-align: left; font-size: 13px; text-transform: uppercase; color: var(--text-secondary);">Quiz</th>
                        <th style="padding: 16px 24px; text-align: left; font-size: 13px; text-transform: uppercase; color: var(--text-secondary);">Score</th>
                        <th style="padding: 16px 24px; text-align: left; font-size: 13px; text-transform: uppercase; color: var(--text-secondary);">Attempted At</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="result" items="${results}">
                        <tr style="border-top: 1px solid #F3F4F6;">
                            <td style="padding: 16px 24px;">
                                <div style="display: flex; align-items: center; gap: 12px;">
                                    <div style="width: 32px; height: 32px; border-radius: 50%; background: #EEF2FF; color: var(--primary-color); display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 12px;">
                                        ${result.user.username.substring(0, 1).toUpperCase()}
                                    </div>
                                    <span style="font-weight: 600;">${result.user.username}</span>
                                </div>
                            </td>
                            <td style="padding: 16px 24px; color: var(--text-primary);">${result.quiz.title}</td>
                            <td style="padding: 16px 24px;">
                                <span style="background: ${ (result.score * 100.0 / result.quiz.questions.size() >= 50) ? 'rgba(34, 197, 94, 0.1)' : 'rgba(239, 68, 68, 0.1)' }; 
                                             color: ${ (result.score * 100.0 / result.quiz.questions.size() >= 50) ? 'var(--success-color)' : 'var(--error-color)' }; 
                                             padding: 4px 12px; border-radius: 20px; font-weight: 600; font-size: 14px;">
                                    ${result.score} / ${result.quiz.questions.size()}
                                </span>
                            </td>
                            <td style="padding: 16px 24px; color: var(--text-secondary); font-size: 14px;">${result.attemptedAt}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty results}">
                        <tr>
                            <td colspan="4" style="padding: 40px; text-align: center; color: var(--text-secondary);">No results recorded yet.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
