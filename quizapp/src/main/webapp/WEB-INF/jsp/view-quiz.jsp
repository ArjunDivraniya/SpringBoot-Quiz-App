<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Inspect Manuscript - Admin Archive</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container" style="max-width: 950px; margin-top: 60px;">
        <div style="margin-bottom: 60px; display: flex; justify-content: space-between; align-items: flex-end;">
            <div>
                <div class="badge" style="margin-bottom: 15px;">Manuscript Inspection</div>
                <h1 class="text-glow" style="font-size: 46px; letter-spacing: -1.5px;">Ancient Blueprint</h1>
                <p style="color: var(--text-secondary); font-size: 18px; font-style: italic; opacity: 0.8;">Examining: <strong>${quiz.title}</strong></p>
            </div>
            <div style="display: flex; gap: 20px;">
                <a href="/admin/quiz/edit/${quiz.id}" class="btn btn-primary">REFINE RECORD</a>
                <a href="/admin/dashboard" class="btn" style="background: rgba(255,255,255,0.03); color: var(--text-secondary); border: 1px solid var(--border-gold);">RETURN TO LEDGER</a>
            </div>
        </div>

        <div class="card" style="border: none; background: rgba(0,0,0,0.3); margin-bottom: 50px; border-left: 8px solid var(--accent-gold); padding: 30px 40px;">
            <p style="margin: 0; color: var(--text-primary); font-weight: 400; font-size: 18px; line-height: 1.8; font-style: italic;">"${quiz.description}"</p>
        </div>

        <c:forEach var="question" items="${quiz.questions}" varStatus="status">
            <div class="card" style="margin-bottom: 40px; border-radius: 0;">
                <div style="display: flex; align-items: flex-start; gap: 20px; margin-bottom: 30px; border-bottom: 1px solid rgba(212,175,55,0.1); padding-bottom: 20px;">
                    <div style="background: var(--accent-gold); color: var(--bg-primary); width: 40px; height: 40px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-family: 'Cinzel', serif; font-weight: 900; flex-shrink: 0; box-shadow: 0 0 15px var(--accent-gold);">
                        ${status.index + 1}
                    </div>
                    <h2 style="font-size: 24px; margin: 0; color: var(--text-primary); text-shadow: none; text-transform: none; letter-spacing: 0;">${question.questionText}</h2>
                </div>

                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    <c:forEach var="option" items="${question.options}">
                        <div class="option-card" style="cursor: default; border-width: 1px; ${option.isCorrect ? 'border-color: var(--accent-gold); background: rgba(212, 175, 55, 0.05); box-shadow: var(--glow-gold);' : 'opacity: 0.6;'}">
                            <span style="font-size: 20px;">${option.isCorrect ? '✒️' : '◈'}</span>
                            <span style="${option.isCorrect ? 'color: var(--accent-gold); font-weight: 800; letter-spacing: 1px;' : 'color: var(--text-secondary);'}">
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
