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

    <div class="container" style="margin-top: 40px;">
        <header style="margin-bottom: 80px; display: flex; justify-content: space-between; align-items: flex-end; flex-wrap: wrap; gap: 40px;">
            <div style="flex: 1; min-width: 300px;">
                <span class="badge">Master Curator Panel</span>
                <h1 class="ink-title" style="font-size: 56px; margin: 10px 0;">Quiz Management</h1>
                <p class="handwritten" style="font-size: 26px; opacity: 0.9; max-width: 650px;">Maintain the integrity and availability of scholarly assessments.</p>
            </div>
            <div style="display: flex; gap: 20px;">
                <a href="/admin/quiz/import" class="btn" style="background: rgba(0, 0, 0, 0.05); color: var(--ink-black); border: 1px solid var(--border-paper);">
                    <svg class="icon-svg" style="width: 18px; height: 18px;" viewBox="0 0 24 24"><path d="M19 9h-4V3H9v6H5l7 7 7-7zM5 18v2h14v-2H5z"/></svg>
                    Import Manuscript
                </a>
                <a href="/admin/quiz/create" class="btn btn-primary">
                    <svg class="icon-svg" style="width: 18px; height: 18px;" viewBox="0 0 24 24"><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z"/></svg>
                    Create New Quiz
                </a>
            </div>
        </header>

        <c:if test="${param.success == 'imported'}">
            <div class="manuscript-card" style="padding: 25px; margin-bottom: 60px; text-align: center; border: 2px solid var(--accent-gold-dark);">
                <span class="handwritten" style="font-size: 28px; color: var(--accent-gold-dark);">
                    ✨ Record has been officially chronicled and indexed.
                </span>
            </div>
        </c:if>

        <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(400px, 1fr)); gap: 50px;">
            <c:forEach var="quiz" items="${quizzes}" varStatus="status">
                <div class="manuscript-card" style="display: flex; flex-direction: column; padding: 50px; min-height: 400px; transform: rotate(${status.index % 2 == 0 ? '0.5deg' : '-0.8deg'});">
                    <div style="flex-grow: 1;">
                        <span class="badge" style="margin-bottom: 25px; font-size: 9px; font-family: 'Cinzel', serif;">
                            ${quiz.questions.size()} STEP ASSESSMENT
                        </span>
                        <h3 class="ink-title" style="font-size: 30px; margin-bottom: 15px; font-style: italic;">${quiz.title}</h3>
                        <p style="color: var(--ink-faded); font-size: 16px; margin-bottom: 40px; font-style: italic; opacity: 0.9;">${quiz.description}</p>
                    </div>
                    <div style="display: flex; gap: 15px; margin-top: auto; border-top: 1px dotted var(--border-paper); padding-top: 35px;">
                        <a href="/admin/quiz/view/${quiz.id}" class="btn" style="background: rgba(0,0,0,0.03); color: var(--ink-black); padding: 12px; font-size: 10px; flex: 1; border: 1px solid var(--border-paper); letter-spacing: 2px;">Inspect</a>
                        <a href="/admin/quiz/edit/${quiz.id}" class="btn" style="background: rgba(0,0,0,0.03); color: var(--ink-black); padding: 12px; font-size: 10px; flex: 1; border: 1px solid var(--border-paper); letter-spacing: 2px;">Refine</a>
                        <a href="/admin/quiz/delete/${quiz.id}" class="btn" style="background: rgba(142, 36, 36, 0.05); color: var(--wax-red); padding: 12px; width: 54px; justify-content: center; border: 1px solid rgba(142, 36, 36, 0.1);" onclick="return confirm('Officially purge this record? This cannot be undone.')">
                            <svg class="icon-svg" style="width: 20px; height: 20px;" viewBox="0 0 24 24"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>
                        </a>
                    </div>
                </div>
            </c:forEach>
            
            <c:if test="${empty quizzes}">
                <div class="manuscript-card" style="grid-column: 1 / -1; text-align: center; padding: 120px 60px; border: 2px dashed var(--border-paper);">
                    <svg class="icon-svg" style="width: 80px; height: 80px; color: var(--ink-faded); opacity: 0.2; margin-bottom: 30px;" viewBox="0 0 24 24"><path d="M20 6h-8l-2-2H4c-1.1 0-1.99.9-1.99 2L2 18c0 1.1.9 2 2 2h16c1.1 0 2-.9 2-2V8c0-1.1-.9-2-2-2zm0 12H4V8h16v10z"/></svg>
                    <h2 class="ink-title" style="margin-bottom: 10px; color: var(--ink-faded); letter-spacing: 2px;">The Archives are Empty</h2>
                    <p class="handwritten" style="font-size: 20px; color: var(--ink-faded); margin-bottom: 40px;">"No chronicles have yet been penned for the seekers."</p>
                    <a href="/admin/quiz/create" class="btn btn-primary" style="min-width: 280px; padding: 18px;">Begin a New Manuscript</a>
                </div>
            </c:if>
        </div>
    </div>

    <footer style="margin-top: 100px; padding: 60px 0; text-align: center; opacity: 0.6;">
        <p style="font-family: 'Cinzel', serif; font-size: 10px; letter-spacing: 5px; color: var(--ink-faded);">MASTER ARCHIVE • CLEARANCE ALPHA • EST. MMXIV</p>
    </footer>
</body>
</html>
