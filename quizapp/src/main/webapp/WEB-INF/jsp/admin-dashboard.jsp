<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Online Quiz System</title>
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

    <div class="container" style="margin-top: 60px;">
        <div style="margin-bottom: 60px; display: flex; justify-content: space-between; align-items: flex-end; flex-wrap: wrap; gap: 24px;">
            <div>
                <span class="badge" style="margin-bottom: 16px;">Admin Control</span>
                <h1 style="font-size: 48px; margin-bottom: 12px; letter-spacing: -2px;">Quiz Repository</h1>
                <p style="color: var(--text-secondary); font-size: 18px; max-width: 600px;">Design, iterate, and monitor your assessments from a single high-energy hub.</p>
            </div>
            <div style="display: flex; gap: 16px;">
                <a href="/admin/quiz/import" class="btn" style="background: white; border: 1px solid #EEE9E5; color: var(--text-primary); box-shadow: var(--shadow-soft);">↑ Import JSON</a>
                <a href="/admin/quiz/create" class="btn btn-primary">+ New Assessment</a>
            </div>
        </div>

        <c:if test="${param.success == 'imported'}">
            <div class="alert alert-success">✨ Awesome! Quiz imported successfully!</div>
        </c:if>
        <c:if test="${param.success == 'updated'}">
            <div class="alert alert-success">✅ Perfect! Quiz updated successfully!</div>
        </c:if>

        <div class="quiz-grid">
            <c:forEach var="quiz" items="${quizzes}">
                <div class="card quiz-card" style="display: flex; flex-direction: column;">
                    <div style="flex-grow: 1;">
                        <span style="display: inline-block; background: var(--bg-color); color: var(--primary-color); padding: 4px 12px; border-radius: 50px; font-size: 11px; font-weight: 800; text-transform: uppercase; margin-bottom: 16px;">
                            ${quiz.questions.size()} Questions
                        </span>
                        <h3 style="font-size: 24px; margin-bottom: 12px; line-height: 1.2;">${quiz.title}</h3>
                        <p style="color: var(--text-secondary); font-size: 14px; margin-bottom: 32px; line-height: 1.6;">${quiz.description}</p>
                    </div>
                    <div style="display: flex; gap: 8px; margin-top: auto; border-top: 1px solid #F9F7F5; padding-top: 20px;">
                        <a href="/admin/quiz/view/${quiz.id}" class="btn" style="background: #FFF9F3; color: var(--primary-color); padding: 10px; font-size: 13px; flex: 1;">View</a>
                        <a href="/admin/quiz/edit/${quiz.id}" class="btn" style="background: #F5F1EE; color: var(--text-primary); padding: 10px; font-size: 13px; flex: 1;">Edit</a>
                        <a href="/admin/quiz/delete/${quiz.id}" class="btn" style="background: #FFF2F2; color: var(--error-color); padding: 10px; font-size: 13px; width: 44px; justify-content: center;" onclick="return confirm('Archive this quiz?')">🗑️</a>
                    </div>
                </div>
            </c:forEach>
            <c:if test="${empty quizzes}">
                <div class="empty-state">
                    <div style="font-size: 64px; margin-bottom: 24px;">📂</div>
                    <h2 style="margin-bottom: 12px;">No Assessments Yet</h2>
                    <p style="color: var(--text-secondary); font-size: 16px; margin-bottom: 32px;">Start by creating your first quiz or importing one from JSON.</p>
                    <a href="/admin/quiz/create" class="btn btn-primary">+ Create First Assessment</a>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>
