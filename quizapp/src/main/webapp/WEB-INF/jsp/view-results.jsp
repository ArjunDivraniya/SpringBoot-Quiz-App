<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Great Archive - Results Ledger</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container" style="margin-top: 60px;">
        <div style="margin-bottom: 80px;">
            <div class="badge" style="margin-bottom: 20px;">Master Access: Archives</div>
            <h1 class="text-glow" style="font-size: 52px; margin-bottom: 12px; letter-spacing: -2px;">Chronicle of Seekers</h1>
            <p style="color: var(--text-secondary); font-size: 18px; font-style: italic; opacity: 0.8;">"An exhaustive record of all trials and achievements within this sanctuary."</p>
        </div>

        <div class="card" style="padding: 0; overflow: hidden; margin-bottom: 100px; border: 1px solid var(--border-gold);">
            <table style="width: 100%; border-collapse: collapse;">
                <thead style="background: rgba(0,0,0,0.5); color: var(--accent-gold);">
                    <tr>
                        <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; letter-spacing: 2px; font-size: 13px;">SCHOLAR IDENTIFIER</th>
                        <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; letter-spacing: 2px; font-size: 13px;">MANUSCRIPT TITLE</th>
                        <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; letter-spacing: 2px; font-size: 13px;">MASTERY ATTAINED</th>
                        <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; letter-spacing: 2px; font-size: 13px;">CHRONICLE DATE</th>
                    </tr>
                </thead>
                <tbody style="color: var(--text-primary);">
                    <c:forEach var="result" items="${results}">
                        <tr style="border-top: 1px solid rgba(212,175,55,0.1);">
                            <td style="padding: 25px; font-weight: 700; color: var(--accent-gold); font-family: 'Cinzel', serif;">${result.user.username}</td>
                            <td style="padding: 25px; opacity: 0.9;">${result.quiz.title}</td>
                            <td style="padding: 25px;">
                                <div style="display: flex; align-items: center; gap: 15px;">
                                    <div style="flex-grow: 1; height: 3px; background: rgba(255,255,255,0.05); max-width: 120px;">
                                        <div class="text-glow" style="height: 100%; background: var(--accent-gold); width: ${result.score * 100 / result.quiz.questions.size()}%"></div>
                                    </div>
                                    <span style="font-weight: 900; color: var(--accent-gold); font-family: 'Cinzel', serif; font-size: 14px;">${result.score} / ${result.quiz.questions.size()}</span>
                                </div>
                            </td>
                            <td style="padding: 25px; color: var(--text-secondary); opacity: 0.7; font-size: 13px;">${result.attemptedAt}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty results}">
                        <tr>
                            <td colspan="4" style="padding: 100px; text-align: center; font-style: italic; color: var(--text-secondary); opacity: 0.5;"> No seeker has completed a trial worthy of chronicling yet. </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <footer style="margin-top: 100px; padding: 40px 0; text-align: center; border-top: 1px solid var(--border-gold); opacity: 0.3;">
        <p style="font-family: 'Cinzel', serif; font-size: 10px; letter-spacing: 3px; color: var(--accent-gold);">ARCHIVE ACCESS RESTRICTED • LEVEL 7 PROTOCOL</p>
    </footer>
</body>
</html>
