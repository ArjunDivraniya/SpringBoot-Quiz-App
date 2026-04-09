<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Master Ledger - Ancient Archive Admin</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container" style="margin-top: 60px;">
        <div style="margin-bottom: 80px; display: flex; justify-content: space-between; align-items: flex-end; flex-wrap: wrap; gap: 30px;">
            <div>
                <div class="badge" style="margin-bottom: 20px;">Master Archive Control</div>
                <h1 class="text-glow" style="font-size: 52px; margin-bottom: 12px; letter-spacing: -2px;">The Grand Ledger</h1>
                <p style="color: var(--text-secondary); font-size: 18px; max-width: 650px; font-style: italic; opacity: 0.8;">"True wisdom lies in the meticulous curation of truth."</p>
            </div>
            <div style="display: flex; gap: 20px;">
                <a href="/admin/quiz/import" class="btn" style="background: rgba(255,255,255,0.05); color: var(--text-secondary); border: 1px solid var(--border-gold);">
                    <svg class="icon-svg" style="width: 16px; height: 16px;" viewBox="0 0 24 24"><path d="M19 9h-4V3H9v6H5l7 7 7-7zM5 18v2h14v-2H5z"/></svg>
                    IMPORT MANUSCRIPT
                </a>
                <a href="/admin/quiz/create" class="btn btn-primary">
                    <svg class="icon-svg" style="width: 16px; height: 16px;" viewBox="0 0 24 24"><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z"/></svg>
                    ETCH NEW QUEST
                </a>
            </div>
        </div>

        <c:if test="${param.success == 'imported'}">
            <div class="alert text-glow" style="background: rgba(212, 175, 55, 0.05); border: 1px solid var(--accent-gold); color: var(--accent-gold); padding: 20px; margin-bottom: 40px; text-align: center; letter-spacing: 2px; font-family: 'Cinzel', serif;">
                MANUSCRIPT HAS BEEN PROPERLY INDEXED IN THE GRAND ARCHIVE.
            </div>
        </c:if>
        <c:if test="${param.success == 'updated'}">
            <div class="alert text-glow" style="background: rgba(212, 175, 55, 0.05); border: 1px solid var(--accent-gold); color: var(--accent-gold); padding: 20px; margin-bottom: 40px; text-align: center; letter-spacing: 2px; font-family: 'Cinzel', serif;">
                THE SACRED RECORD HAS BEEN SUCCESSFULLY UPDATED.
            </div>
        </c:if>

        <div class="quiz-grid" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(360px, 1fr)); gap: 40px;">
            <c:forEach var="quiz" items="${quizzes}">
                <div class="card" style="display: flex; flex-direction: column; padding: 40px; border-radius: 0;">
                    <div style="flex-grow: 1;">
                        <span class="badge" style="margin-bottom: 20px;">
                            ${quiz.questions.size()} LESSONS IDENTIFIED
                        </span>
                        <h3 class="text-glow" style="font-size: 26px; margin-bottom: 15px; line-height: 1.2; color: var(--accent-gold); letter-spacing: 1px;">${quiz.title}</h3>
                        <p style="color: var(--text-secondary); opacity: 0.8; font-size: 14px; margin-bottom: 40px; line-height: 1.8;">${quiz.description}</p>
                    </div>
                    <div style="display: flex; gap: 12px; margin-top: auto; border-top: 1px solid var(--border-gold); padding-top: 30px;">
                        <a href="/admin/quiz/view/${quiz.id}" class="btn" style="background: rgba(255,255,255,0.03); color: var(--text-primary); padding: 12px; font-size: 11px; flex: 1; border: 1px solid var(--border-gold);">INSPECT</a>
                        <a href="/admin/quiz/edit/${quiz.id}" class="btn" style="background: rgba(255,255,255,0.03); color: var(--text-primary); padding: 12px; font-size: 11px; flex: 1; border: 1px solid var(--border-gold);">REFINE</a>
                        <a href="/admin/quiz/delete/${quiz.id}" class="btn" style="background: var(--error-ruby); color: white; padding: 12px; font-size: 11px; width: 50px; justify-content: center; border: 1px solid #5D4037;" onclick="return confirm('Do you wish to permanently expunge this record from the archive?')">
                            <svg class="icon-svg" style="width: 14px; height: 14px; fill: white;" viewBox="0 0 24 24"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>
                        </a>
                    </div>
                </div>
            </c:forEach>
            <c:if test="${empty quizzes}">
                <div class="card" style="grid-column: 1 / -1; text-align: center; padding: 100px 50px; border: 1px solid var(--accent-gold); background: rgba(0,0,0,0.3);">
                    <div class="gold-pulse" style="font-size: 80px; margin-bottom: 30px;">
                        <svg class="icon-svg icon-gold" style="width: 80px; height: 80px;" viewBox="0 0 24 24"><path d="M20 6h-8l-2-2H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V8c0-1.1-.9-2-2-2zm0 12H4V8h16v10z"/></svg>
                    </div>
                    <h2 class="text-glow" style="margin-bottom: 15px; letter-spacing: 3px;">THE ARCHIVE CHAMBER IS VACANT</h2>
                    <p style="color: var(--text-secondary); font-size: 16px; margin-bottom: 40px; opacity: 0.8;">No manuscripts found. Begin by etching your first trial.</p>
                    <a href="/admin/quiz/create" class="btn btn-primary">ETCH FIRST TRIAL</a>
                </div>
            </c:if>
        </div>
    </div>

    <footer style="margin-top: 150px; padding: 60px 0; text-align: center; border-top: 1px solid var(--border-gold); opacity: 0.3;">
        <p style="font-family: 'Cinzel', serif; font-size: 11px; letter-spacing: 3px; color: var(--accent-gold);">SECRET ARCHIVE • CLEARANCE LEVEL ALPHA • MMXIV</p>
    </footer>
</body>
</html>
