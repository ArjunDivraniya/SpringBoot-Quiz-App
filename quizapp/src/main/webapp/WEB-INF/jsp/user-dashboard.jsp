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

    <div class="container" style="margin-top: 40px;">
        <header style="margin-bottom: 80px; display: flex; justify-content: space-between; align-items: flex-end; flex-wrap: wrap; gap: 40px;">
            <div style="flex: 1; min-width: 300px;">
                <span class="badge">Scholarly Overview</span>
                <h1 class="ink-title" style="font-size: 56px; margin: 10px 0;">Greetings, ${not empty user ? user.username : 'Seeker'}</h1>
                <p class="handwritten" style="font-size: 26px; opacity: 0.9; max-width: 600px;">Review your findings and choose a new path of inquiry.</p>
            </div>
            <div class="manuscript-card" style="padding: 30px; min-width: 320px; text-align: right; transform: rotate(1deg);">
                <p style="font-family: 'Cinzel', serif; font-weight: 900; font-size: 11px; text-transform: uppercase; margin-bottom: 5px; color: var(--ink-faded); letter-spacing: 2px;">Academy Rank</p>
                <p style="font-size: 36px; font-weight: 900; margin: 0; color: var(--accent-gold-dark);">RANK #124</p>
                <div style="width: 100%; height: 1px; background: var(--border-paper); margin: 15px 0;"></div>
                <p class="handwritten" style="font-size: 18px;">Mastery Level: 98.4%</p>
            </div>
        </header>

        <section>
            <div style="display: flex; align-items: center; margin-bottom: 50px; gap: 30px;">
                <h2 class="ink-title" style="font-size: 32px; margin: 0; white-space: nowrap;">Available Manuscripts</h2>
                <div style="height: 1px; flex-grow: 1; background: var(--border-paper);"></div>
                <span class="badge">${quizzes.size()} Records Found</span>
            </div>
            
            <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(360px, 1fr)); gap: 40px;">
                <c:forEach var="quiz" items="${quizzes}" varStatus="status">
                    <a href="/user/quiz/attempt/${quiz.id}" class="manuscript-card" style="text-decoration: none; display: flex; flex-direction: column; min-height: 340px; transform: rotate(${status.index % 2 == 0 ? '-1deg' : '0.8deg'}); padding: 40px;">
                        <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 30px;">
                            <div style="color: var(--accent-gold-dark); width: 60px; height: 60px; display: flex; align-items: center; justify-content: center; border: 1px solid var(--border-paper); background: rgba(0,0,0,0.03);">
                                <svg class="icon-svg" style="width: 30px; height: 30px;" viewBox="0 0 24 24"><path d="M12 3L1 9l11 6 9-4.91V17h2V9L12 3zM5.89 12.55L12 15.88l6.11-3.33c.01-.01.01-.01.01-.02V13h-4v2h4v.13l-6.11 3.32-6.12-3.33v-3.05z"/></svg>
                            </div>
                            <span class="badge" style="font-size: 9px; font-family: 'Cinzel', serif;">
                                ${quiz.questions.size()} STEPS
                            </span>
                        </div>
                        <h3 class="ink-title" style="font-size: 26px; margin-bottom: 12px; font-style: italic;">${quiz.title}</h3>
                        <p style="color: var(--ink-faded); font-size: 15px; margin-bottom: 30px; font-style: italic;">${quiz.description}</p>
                        <div style="margin-top: auto; display: flex; align-items: center; gap: 10px; font-family: 'Cinzel', serif; font-weight: 800; color: var(--accent-gold-dark); font-size: 11px; text-transform: uppercase; letter-spacing: 2px;">
                            Start Assessment <svg class="icon-svg" viewBox="0 0 24 24" style="width: 16px; height: 16px;"><path d="M12 4l-1.41 1.41L16.17 11H4v2h12.17l-5.58 5.59L12 20l8-8z"/></svg>
                        </div>
                    </a>
                </c:forEach>
            </div>
        </section>

        <c:if test="${not empty results}">
            <section style="margin-top: 120px; margin-bottom: 80px;">
                <div style="display: flex; align-items: center; margin-bottom: 50px; gap: 30px;">
                    <div style="height: 1px; flex-grow: 1; background: var(--border-paper);"></div>
                    <h2 class="ink-title" style="font-size: 32px; margin: 0; text-align: center;">Chronicles of Achievement</h2>
                    <div style="height: 1px; flex-grow: 1; background: var(--border-paper);"></div>
                </div>
                
                <div class="manuscript-card" style="padding: 0; overflow: hidden; transform: rotate(0.3deg);">
                    <table style="width: 100%; border-collapse: collapse;">
                        <thead>
                            <tr style="border-bottom: 1px solid var(--border-paper);">
                                <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; font-size: 12px; color: var(--ink-faded); letter-spacing: 2px;">Manuscript Title</th>
                                <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; font-size: 12px; color: var(--ink-faded); letter-spacing: 2px;">Knowledge Score</th>
                                <th style="padding: 25px; text-align: left; font-family: 'Cinzel', serif; font-size: 12px; color: var(--ink-faded); letter-spacing: 2px;">Date of Deed</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="result" items="${results}">
                                <tr style="border-bottom: 1px dotted var(--border-paper);">
                                    <td style="padding: 25px; font-weight: 700; color: var(--ink-black); font-style: italic;">${result.quiz.title}</td>
                                    <td style="padding: 25px;">
                                        <div style="display: flex; align-items: center; gap: 15px;">
                                            <div style="flex-grow: 1; height: 4px; background: rgba(0,0,0,0.05); max-width: 150px; border-radius: 2px; overflow: hidden;">
                                                <div style="height: 100%; background: var(--accent-gold-dark); width: ${result.score * 100 / result.quiz.questions.size()}%"></div>
                                            </div>
                                            <span class="handwritten" style="font-size: 20px;">${result.score}/${result.quiz.questions.size()}</span>
                                        </div>
                                    </td>
                                    <td style="padding: 25px; color: var(--ink-faded); font-size: 14px; font-style: italic;">${result.attemptedAt}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </section>
        </c:if>
    </div>

    <footer style="margin-top: 100px; padding: 60px 0; text-align: center; opacity: 0.6;">
        <p style="font-family: 'Cinzel', serif; font-size: 10px; letter-spacing: 5px; color: var(--ink-faded);">HERITAGE MANUSCRIPTS • SCRIPTORIUM GRADE • EST. MMXIV</p>
    </footer>
</body>
</html>
