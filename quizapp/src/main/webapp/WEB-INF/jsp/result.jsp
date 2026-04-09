<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Great Chronicle - Score of Legend</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body style="display: flex; flex-direction: column; min-height: 100vh;">
    <jsp:include page="fragments/navbar.jsp" />

    <div class="container" style="max-width: 800px; margin-top: 60px; flex-grow: 1;">
        <div class="card" style="text-align: center; padding: 80px 50px;">
            <div class="gold-pulse" style="font-size: 100px; margin-bottom: 30px;">🎖️</div>
            <h1 class="text-glow" style="margin-bottom: 15px; letter-spacing: 5px;">DEED OF COMPLETION</h1>
            <p style="color: var(--text-secondary); font-size: 18px; font-style: italic; margin-bottom: 50px; opacity: 0.8;">
                "Your intellectual prowess has been tested and properly chronicled."
            </p>

            <div style="margin: 50px auto; max-width: 400px; border: 2px solid var(--accent-gold); padding: 40px; background: rgba(0,0,0,0.2); box-shadow: var(--shadow-lux);">
                <p style="font-family: 'Cinzel', serif; font-size: 14px; color: var(--accent-gold); margin-bottom: 15px; letter-spacing: 4px;">FINAL MASTERY PERCENTILE</p>
                <h2 class="text-glow" style="font-size: 96px; margin: 0; line-height: 1; color: var(--text-primary);">
                    ${score}<span style="font-size: 32px; opacity: 0.5; font-family: 'Spectral', serif;"> / ${quiz.questions.size()}</span>
                </h2>
                <div style="width: 100%; height: 2px; background: var(--gold-gradient); margin: 25px 0;"></div>
                <p style="font-family: 'Cinzel', serif; font-size: 12px; color: var(--text-secondary); letter-spacing: 2px;">AUTHENTICATED AT ARCHIVE HEADQUARTERS</p>
            </div>

            <div style="margin-bottom: 60px;">
                <c:choose>
                    <c:when test="${score == quiz.questions.size()}">
                        <p class="text-glow" style="font-family: 'Cinzel', serif; font-weight: 700; color: var(--accent-gold); font-size: 22px;">MAGNUM OPUS. You are a Grand Master of these arts.</p>
                    </c:when>
                    <c:when test="${score >= quiz.questions.size() / 2}">
                        <p style="font-family: 'Cinzel', serif; font-weight: 700; color: var(--text-primary); font-size: 20px;">EXCELLENCE ATTAINED. Your name will be remembered.</p>
                    </c:when>
                    <c:otherwise>
                        <p style="font-family: 'Cinzel', serif; font-weight: 700; color: var(--text-secondary); font-size: 18px;">PERSISTENCE REQUIRED. The records await your return.</p>
                    </c:otherwise>
                </c:choose>
            </div>

            <div style="display: flex; gap: 25px; justify-content: center;">
                <a href="/user/dashboard" class="btn btn-primary">RETURN TO CHAMBERS</a>
                <a href="/user/results" class="btn" style="background: rgba(255,255,255,0.05); color: var(--text-secondary); border: 1px solid var(--border-gold);">VIEW ALL ACHIEVEMENTS</a>
            </div>
        </div>
    </div>
    
    <footer style="margin-top: 100px; padding: 40px 0; text-align: center; border-top: 1px solid var(--border-gold); opacity: 0.5;">
        <p style="font-family: 'Cinzel', serif; font-size: 11px; letter-spacing: 2px; color: var(--accent-gold);">© ANCIENT ARCHIVE SYSTEM • EST. MMXIV</p>
    </footer>
</body>
</html>
