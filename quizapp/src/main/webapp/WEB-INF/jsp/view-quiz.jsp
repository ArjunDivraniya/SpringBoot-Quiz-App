<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Quiz - Online Quiz System</title>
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

    <div class="container" style="max-width: 900px;">
        <div style="margin-bottom: 60px; display: flex; justify-content: space-between; align-items: flex-end;">
            <div>
                <span style="background: #FFE8D6; color: var(--primary-color); padding: 6px 16px; border-radius: 50px; font-size: 13px; font-weight: 800; text-transform: uppercase; margin-bottom: 16px; display: inline-block;">Blueprint Insight</span>
                <h1 style="font-size: 42px; margin-bottom: 8px; letter-spacing: -1.5px;">Assessment Preview</h1>
                <p style="color: var(--text-secondary); font-size: 18px;">Inspecting: <strong>${quiz.title}</strong></p>
            </div>
            <div style="display: flex; gap: 16px;">
                <a href="/admin/quiz/edit/${quiz.id}" class="btn btn-primary">Edit Quiz</a>
                <a href="/admin/dashboard" class="btn" style="background: #F5F1EE; color: var(--text-secondary);">Back</a>
            </div>
        </div>

        <div class="card" style="border: none; background: #FFF9F3; margin-bottom: 40px; border-left: 6px solid var(--primary-color); padding: 24px 32px;">
            <p style="margin: 0; color: var(--text-primary); font-weight: 600; font-size: 15px; line-height: 1.6;">${quiz.description}</p>
        </div>

        <c:forEach var="question" items="${quiz.questions}" varStatus="status">
            <div class="card">
                <div style="display: flex; align-items: flex-start; gap: 16px; margin-bottom: 24px;">
                    <div style="background: var(--primary-color); color: white; width: 32px; height: 32px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: 800; flex-shrink: 0;">
                        ${status.index + 1}
                    </div>
                    <h2 style="font-size: 20px; margin: 0; padding-top: 4px;">${question.questionText}</h2>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                    <c:forEach var="option" items="${question.options}">
                        <div class="option-card" style="cursor: default; border-width: 2px; ${option.isCorrect ? 'border-color: var(--success-color); background: rgba(34, 197, 94, 0.05);' : 'border-color: #F3F4F6; opacity: 0.8;'}">
                            <span style="margin-right: 12px;">${option.isCorrect ? '✅' : '⚪'}</span>
                            <span style="${option.isCorrect ? 'color: var(--success-color); font-weight: 700;' : 'color: var(--text-secondary);'}">
                                ${option.optionText}
                            </span>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </c:forEach>
    </div>
</body>
</html>
