<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Grand Library - Premium Archive</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <jsp:include page="fragments/navbar.jsp" />

    <div class="container" style="margin-top: 50px;">
        <header style="margin-bottom: 80px; display: flex; justify-content: space-between; align-items: flex-end;">
            <div>
                <span class="badge" style="margin-bottom: 20px;">Master Archive Access</span>
                <h1 class="text-glow" style="font-size: 52px; margin-bottom: 12px; letter-spacing: -2px;">Welcome, Scholar ${not empty user ? user.username : 'Seeker'}</h1>
                <p style="color: var(--text-secondary); font-size: 18px; font-style: italic; opacity: 0.8;">"In this chamber, every volume is a test of your resolve."</p>
            </div>
            <div style="text-align: right; background: rgba(212, 175, 55, 0.05); padding: 30px; border: 1px solid var(--accent-gold); box-shadow: var(--shadow-lux);">
                <p style="font-family: 'Cinzel', serif; font-weight: 800; font-size: 11px; text-transform: uppercase; margin-bottom: 8px; color: var(--accent-gold); letter-spacing: 2px;">Grand Achievement Rank</p>
                <p class="text-glow" style="font-size: 32px; font-weight: 800; margin: 0; color: var(--text-primary);">#124</p>
                <div class="scroll-decor" style="margin: 15px 0;"></div>
                <p style="font-size: 12px; color: var(--text-secondary); margin-top: 8px;">Top 5% of all Knowledge Seekers</p>
            </div>
        </header>

        <section>
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 40px;">
                <h2 style="font-size: 30px; margin: 0; letter-spacing: 2px;">Sacred Manuscripts</h2>
                <span style="color: var(--text-secondary); font-weight: 600; font-size: 14px; text-transform: uppercase; letter-spacing: 1px;">${quizzes.size()} Tomes Identified</span>
            </div>
            
            <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(350px, 1fr)); gap: 40px;">
                <c:forEach var="quiz" items="${quizzes}">
                    <a href="/user/quiz/attempt/${quiz.id}" class="card" style="padding: 40px; text-decoration: none; display: flex; flex-direction: column;">
                        <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 30px;">
                            <div style="background: var(--gold-gradient); color: var(--bg-primary); width: 60px; height: 60px; display: flex; align-items: center; justify-content: center; font-size: 30px; border: 1px solid #C19A6B;">
                                <svg class="icon-svg" style="width: 32px; height: 32px;" viewBox="0 0 24 24"><path d="M12 3L1 9l11 6 9-4.91V17h2V9L12 3zM5.89 12.55L12 15.88l6.11-3.33c.01-.01.01-.01.01-.02V13h-4v2h4v.13l-6.11 3.32-6.12-3.33v-3.05z"/></svg>
                            </div>
                            <span class="badge">
                                ${quiz.questions.size()} LESSONS
                            </span>
                        </div>
                        <h3 style="font-size: 24px; margin-bottom: 15px; line-height: 1.2; color: var(--accent-gold); letter-spacing: 1px;">${quiz.title}</h3>
                        <p style="color: var(--text-secondary); font-size: 15px; margin-bottom: 40px; line-height: 1.8; opacity: 0.9;">${quiz.description}</p>
                        <div style="display: flex; align-items: center; gap: 12px; font-weight: 900; color: var(--accent-gold); font-size: 13px; text-transform: uppercase; letter-spacing: 3px; font-family: 'Cinzel', serif; margin-top: auto;">
                            INITIATE TRIAL 
                            <svg class="icon-svg icon-gold" style="width: 18px; height: 18px;" viewBox="0 0 24 24"><path d="M12 4l-1.41 1.41L16.17 11H4v2h12.17l-5.58 5.59L12 20l8-8z"/></svg>
                        </div>
                    </a>
                </c:forEach>
            </div>
        </section>

        <c:if test="${not empty results}">
            <section style="margin-top: 100px; margin-bottom: 100px;">
                <h2 style="margin-bottom: 40px; text-align: center; letter-spacing: 5px;">LEGENDARY CHRONICLES</h2>
                <div class="card" style="padding: 0; border: 1px solid var(--border-gold);">
                    <table>
                        <thead>
                            <tr style="background: rgba(0,0,0,0.3);">
                                <th>MANUSCRIPT TITLE</th>
                                <th>MASTERY PERCENTILE</th>
                                <th>CHRONICLE DATE</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="result" items="${results}">
                                <tr>
                                    <td style="font-weight: 700; color: var(--accent-gold); font-family: 'Cinzel', serif;">${result.quiz.title}</td>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 15px;">
                                            <div style="flex-grow: 1; height: 4px; background: rgba(212, 175, 55, 0.1); border: 1px solid rgba(212, 175, 55, 0.2); max-width: 150px;">
                                                <div class="text-glow" style="height: 100%; background: var(--accent-gold); width: ${result.score * 100 / result.quiz.questions.size()}%"></div>
                                            </div>
                                            <span style="font-weight: 900; color: var(--accent-gold); font-family: 'Cinzel', serif;">${result.score}/${result.quiz.questions.size()}</span>
                                        </div>
                                    </td>
                                    <td style="color: var(--text-secondary); opacity: 0.8; font-size: 14px;">${result.attemptedAt}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </section>
        </c:if>
    </div>
</body>
</html>
