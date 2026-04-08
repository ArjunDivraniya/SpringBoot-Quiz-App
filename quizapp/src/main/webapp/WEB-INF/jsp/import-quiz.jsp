<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Import Quiz - Online Quiz System</title>
    <link rel="stylesheet" href="/css/styles.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;800&display=swap" rel="stylesheet">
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

    <div class="container" style="max-width: 840px;">
        <div style="margin-bottom: 40px; display: flex; justify-content: space-between; align-items: flex-end;">
            <div>
                <span style="background: #FFE8D6; color: var(--primary-color); padding: 6px 16px; border-radius: 50px; font-size: 13px; font-weight: 800; text-transform: uppercase; margin-bottom: 16px; display: inline-block;">Bulk Actions</span>
                <h1 style="font-size: 42px; margin-bottom: 8px; letter-spacing: -1.5px;">JSON Import</h1>
                <p style="color: var(--text-secondary); font-size: 18px;">Paste your structured data to generate assessments instantly.</p>
            </div>
            <a href="/admin/dashboard" style="color: var(--text-secondary); text-decoration: none; font-weight: 700; margin-bottom: 8px;">Cancel</a>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger" style="margin-bottom: 32px;">
                <span>⚠️ ${error}</span>
            </div>
        </c:if>

        <form action="/admin/quiz/import" method="post">
            <div class="card" style="margin-bottom: 40px; border-top: 6px solid var(--primary-color);">
                <label style="display: block; font-weight: 700; margin-bottom: 12px; color: var(--text-secondary);">JSON Schema Content</label>
                <textarea name="jsonContent" class="form-control" rows="12" placeholder='{"title": "...", "questions": [...]}' style="font-family: monospace; font-size: 14px; background: #FFFDFB; border-color: #EEE9E5;" required></textarea>
                <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 24px; padding: 16px;">Validate & Import Now →</button>
            </div>
        </form>

        <div class="card" style="background: #FFF9F3; border: 1px dashed var(--primary-color); padding: 32px;">
            <h3 style="margin-bottom: 16px; font-size: 20px;">📋 Sample JSON Structure</h3>
            <p style="color: var(--text-secondary); font-size: 14px; margin-bottom: 24px;">Use this format to ensure a successful import. You can include multiple options per question.</p>
            <pre style="background: rgba(255,255,255,0.7); padding: 20px; border-radius: 12px; font-size: 13px; overflow-x: auto; color: var(--text-primary); border: 1px solid rgba(255,122,0,0.1);">
{
  "title": "General Knowledge",
  "description": "Test your basic knowledge",
  "questions": [
    {
      "questionText": "Which planet is known as the Red Planet?",
      "options": [
        {"optionText": "Earth", "isCorrect": false},
        {"optionText": "Mars", "isCorrect": true},
        {"optionText": "Jupiter", "isCorrect": false}
      ]
    }
  ]
}</pre>
        </div>
    </div>
</body>
</html>
