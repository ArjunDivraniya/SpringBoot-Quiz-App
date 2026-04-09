<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Personal Archives - Heritage Manuscripts</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <jsp:include page="fragments/navbar.jsp" />

    <div class="container">
        <header class="hero-header">
            <div>
                <span class="manuscript-badge">Scholar's Overview</span>
                <h1 class="hero-title">Greetings, ${not empty user ? user.username : 'Seeker'}</h1>
                <p class="hero-subtitle">Review your achievements and choose a new path of inquiry.</p>
            </div>
            <div class="manuscript-card" style="padding: 25px; min-width: 300px; text-align: right; transform: rotate(0.5deg);">
                <p style="font-family: 'Cinzel', serif; font-weight: 700; font-size: 11px; color: var(--accent-gold-dark); letter-spacing: 2px;">ACADEMY RANK</p>
                <p style="font-size: 32px; font-weight: 900; margin: 5px 0; color: var(--ink-black);">LEVEL #12</p>
                <div style="height: 1px; background: var(--border-paper); margin: 10px 0;"></div>
                <p class="handwritten" style="font-size: 18px;">Mastery: 98.4%</p>
            </div>
        </header>

        <section>
            <div style="display: flex; align-items: center; margin-bottom: 40px; gap: 20px;">
                <h2 style="font-size: 28px; margin: 0; white-space: nowrap;">Available Manuscripts</h2>
                <div style="height: 1px; flex-grow: 1; background: var(--border-paper);"></div>
                <span class="manuscript-badge">${quizzes.size()} Records</span>
            </div>
            
            <div class="manuscript-grid">
                <c:forEach var="quiz" items="${quizzes}" varStatus="status">
                    <a href="/user/quiz/attempt/${quiz.id}" class="manuscript-card" style="text-decoration: none; display: flex; flex-direction: column; padding: 35px;">
                        <div style="display: flex; justify-content: space-between; margin-bottom: 25px;">
                            <div style="color: var(--accent-gold-dark); width: 50px; height: 50px; display: flex; align-items: center; justify-content: center; border: 1px solid var(--border-paper); background: rgba(0,0,0,0.02);">
                                <svg class="icon-svg" style="width: 24px; height: 24px;" viewBox="0 0 24 24"><path d="M12 3L1 9l11 6 9-4.91V17h2V9L12 3zM5.89 12.55L12 15.88l6.11-3.33c.01-.01.01-.01.01-.02V13h-4v2h4v.13l-6.11 3.32-6.12-3.33v-3.05z"/></svg>
                            </div>
                            <span class="manuscript-badge">
                                ${quiz.questions.size()} Steps
                            </span>
                        </div>
                        <h3 style="font-size: 24px; margin-bottom: 10px; font-style: italic;">${quiz.title}</h3>
                        <p style="color: var(--ink-faded); font-size: 14px; margin-bottom: 25px; font-style: italic;">${quiz.description}</p>
                        <div style="margin-top: auto; display: flex; align-items: center; gap: 8px; font-family: 'Cinzel', serif; font-weight: 700; color: var(--accent-gold-dark); font-size: 11px; letter-spacing: 2px;">
                            Start Assessment <svg class="icon-svg" viewBox="0 0 24 24" style="width: 14px; height: 14px;"><path d="M12 4l-1.41 1.41L16.17 11H4v2h12.17l-5.58 5.59L12 20l8-8z"/></svg>
                        </div>
                    </a>
                </c:forEach>
            </div>
        </section>

        <c:if test="${not empty results}">
            <section style="margin-top: 100px;">
                <div style="display: flex; align-items: center; margin-bottom: 40px; gap: 20px;">
                    <div style="height: 1px; flex-grow: 1; background: var(--border-paper);"></div>
                    <h2 style="font-size: 28px; margin: 0; text-align: center;">Chronicles of Achievement</h2>
                    <div style="height: 1px; flex-grow: 1; background: var(--border-paper);"></div>
                </div>
                
                <div class="manuscript-card" style="padding: 0; overflow: hidden;">
                    <table style="width: 100%; border-collapse: collapse;">
                        <thead>
                            <tr style="border-bottom: 1px solid var(--border-paper); background: rgba(0,0,0,0.02);">
                                <th style="padding: 20px; text-align: left; font-family: 'Cinzel', serif; font-size: 11px; color: var(--ink-faded); letter-spacing: 2px;">TITLE</th>
                                <th style="padding: 20px; text-align: left; font-family: 'Cinzel', serif; font-size: 11px; color: var(--ink-faded); letter-spacing: 2px;">MASTERY</th>
                                <th style="padding: 20px; text-align: left; font-family: 'Cinzel', serif; font-size: 11px; color: var(--ink-faded); letter-spacing: 2px;">DATE</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="result" items="${results}">
                                <tr style="border-bottom: 1px dotted var(--border-paper);">
                                    <td style="padding: 20px; font-weight: 700; color: var(--ink-black); font-style: italic;">${result.quiz.title}</td>
                                    <td style="padding: 20px;">
                                        <div style="display: flex; align-items: center; gap: 12px;">
                                            <div style="flex-grow: 1; height: 3px; background: rgba(0,0,0,0.05); max-width: 120px; border-radius: 2px; overflow: hidden;">
                                                <div style="height: 100%; background: var(--accent-gold-dark); width: ${result.score * 100 / result.quiz.questions.size()}%"></div>
                                            </div>
                                            <span class="handwritten" style="font-size: 18px;">${result.score}/${result.quiz.questions.size()}</span>
                                        </div>
                                    </td>
                                    <td style="padding: 20px; color: var(--ink-faded); font-size: 13px; font-style: italic;">${result.attemptedAt}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </section>
        </c:if>
    </div>

    <footer class="scriptorium-footer">
        <p class="footer-sigil">HERITAGE MANUSCRIPTS • ACCESS LEVEL: INITIATE • EST. MMXIV</p>
    </footer>

    <footer style="margin-top: 100px; padding: 60px 0; text-align: center; opacity: 0.6;">
        <p style="font-family: 'Cinzel', serif; font-size: 10px; letter-spacing: 5px; color: var(--ink-faded);">HERITAGE MANUSCRIPTS • SCRIPTORIUM GRADE • EST. MMXIV</p>
    </footer>
</body>
</html>
