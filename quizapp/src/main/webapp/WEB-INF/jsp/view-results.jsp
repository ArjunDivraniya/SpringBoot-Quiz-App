<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Global Chronicles - Archive Master</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container" style="margin-top: 40px;">
        <header style="margin-bottom: 60px;">
            <span class="badge">Institutional Archives</span>
            <h1 class="ink-title" style="font-size: 56px; margin: 10px 0;">Official Ledger of Mastery</h1>
            <p class="handwritten" style="font-size: 26px; opacity: 0.9;">"Chronology of all scholarly deeds performed within the Academy."</p>
            <div style="width: 100%; height: 1px; background: var(--border-paper); margin-top: 40px;"></div>
        </header>

        <div class="manuscript-card" style="padding: 0; overflow: hidden; transform: rotate(0.2deg);">
            <table style="width: 100%; border-collapse: collapse;">
                <thead>
                    <tr style="border-bottom: 1px solid var(--border-paper); background: rgba(0,0,0,0.02);">
                        <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; font-size: 11px; color: var(--ink-faded); letter-spacing: 2px;">Scholar</th>
                        <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; font-size: 11px; color: var(--ink-faded); letter-spacing: 2px;">Manuscript Path</th>
                        <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; font-size: 11px; color: var(--ink-faded); letter-spacing: 2px;">Level of Mastery</th>
                        <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; font-size: 11px; color: var(--ink-faded); letter-spacing: 2px;">Date of Inscription</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="result" items="${results}">
                        <tr style="border-bottom: 1px dotted var(--border-paper);">
                            <td style="padding: 25px;">
                                <div style="display: flex; align-items: center; gap: 15px;">
                                    <div class="handwritten" style="font-size: 26px; color: var(--ink-black); line-height: 1;">
                                        ${result.user.username}
                                    </div>
                                </div>
                            </td>
                            <td style="padding: 25px; font-weight: 700; color: var(--ink-black); font-style: italic;">${result.quiz.title}</td>
                            <td style="padding: 25px;">
                                <div style="display: flex; align-items: center; gap: 15px;">
                                    <div style="flex-grow: 1; height: 3px; background: rgba(0,0,0,0.05); max-width: 120px; overflow: hidden;">
                                        <div style="height: 100%; background: var(--accent-gold-dark); width: ${result.score * 100 / result.quiz.questions.size()}%"></div>
                                    </div>
                                    <span class="handwritten" style="font-size: 22px;">${result.score}/${result.quiz.questions.size()}</span>
                                </div>
                            </td>
                            <td style="padding: 25px; color: var(--ink-faded); font-size: 14px; font-style: italic;">${result.attemptedAt}</td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty results}">
                        <tr>
                            <td colspan="4" style="text-align: center; padding: 100px;">
                                <p class="handwritten" style="font-size: 24px; color: var(--ink-faded);">"No deeds have been chronicled in the ledger thus far."</p>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>

    <footer style="margin-top: 100px; padding: 60px 0; text-align: center; opacity: 0.6;">
        <p style="font-family: 'Cinzel', serif; font-size: 10px; letter-spacing: 5px; color: var(--ink-faded);">MASTER ARCHIVE • CLEARANCE ALPHA • MMXIV</p>
    </footer>
</body>
</html>
