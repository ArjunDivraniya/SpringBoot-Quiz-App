<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>High Scriptorium - Archive Master</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container">
        <header class="hero-header">
            <div>
                <span class="manuscript-badge">Archive Custodian Panel</span>
                <h1 class="hero-title">Quiz Management</h1>
                <p class="hero-subtitle">Protect the integrity of scholarly chronicles and assessments.</p>
            </div>
            <div style="display: flex; gap: 20px;">
                <a href="/admin/quiz/import" class="btn">
                    <svg class="icon-svg" style="width: 18px; height: 18px;" viewBox="0 0 24 24"><path d="M19 9h-4V3H9v6H5l7 7 7-7zM5 18v2h14v-2H5z"/></svg>
                    Import Manuscript
                </a>
                <a href="/admin/quiz/create" class="btn btn-primary">
                    <svg class="icon-svg" style="width: 18px; height: 18px;" viewBox="0 0 24 24"><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z"/></svg>
                    New Manuscript
                </a>
            </div>
        </header>

        <c:if test="${param.success == 'imported'}">
            <div class="manuscript-card" style="padding: 30px; margin-bottom: 50px; text-align: center; border: 1px solid var(--accent-gold);">
                <span class="handwritten">✨ Chronicle successfully indexed in the archives.</span>
            </div>
        </c:if>

        <div class="manuscript-grid">
            <c:forEach var="quiz" items="${quizzes}" varStatus="status">
                <div class="manuscript-card" style="display: flex; flex-direction: column;">
                    <div style="flex-grow: 1;">
                        <span class="manuscript-badge" style="margin-bottom: 20px;">
                            ${quiz.questions.size()} Step Scroll
                        </span>
                        <h3 style="font-size: 26px; margin-bottom: 12px; font-style: italic;">${quiz.title}</h3>
                        <p style="color: var(--ink-faded); font-size: 15px; margin-bottom: 30px; font-style: italic;">${quiz.description}</p>
                    </div>
                    <div style="display: flex; gap: 12px; margin-top: auto; border-top: 1px solid var(--border-paper); padding-top: 25px;">
                        <a href="/admin/quiz/view/${quiz.id}" class="btn" style="padding: 10px; font-size: 11px; flex: 1;">Inspect</a>
                        <a href="/admin/quiz/edit/${quiz.id}" class="btn" style="padding: 10px; font-size: 11px; flex: 1;">Refine</a>
                        <a href="/admin/quiz/delete/${quiz.id}" class="btn" style="width: 45px; justify-content: center; background: rgba(163, 38, 38, 0.05); color: var(--wax-red);" onclick="return confirm('Purge this record from the scriptorium?')">
                            <svg class="icon-svg" style="width: 18px; height: 18px;" viewBox="0 0 24 24"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>
                        </a>
                    </div>
                </div>
            </c:forEach>
            
            <c:if test="${empty quizzes}">
                <div class="manuscript-card" style="grid-column: 1 / -1; text-align: center; padding: 100px 40px;">
                    <h2 class="hero-title" style="font-size: 32px !important; color: var(--ink-faded);">The Library is Empty</h2>
                    <p class="handwritten">"Waiting for the first scribe to pen their knowledge."</p>
                </div>
            </c:if>
        </div>
    </div>

    <footer class="scriptorium-footer">
        <p class="footer-sigil">MASTER ARCHIVE • ACCESS LEVEL: SELECT • EST. MMXIV</p>
    </footer>
</body>
</html>
