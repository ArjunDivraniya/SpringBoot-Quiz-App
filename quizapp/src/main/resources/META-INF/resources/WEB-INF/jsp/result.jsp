<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Scroll of Achievement - Mastery Revealed</title>
    <link rel="stylesheet" href="/css/styles.css">
    <style>
        .certificate-seal {
            width: 140px;
            height: 140px;
            background: url('/images/wax-seal.png') no-repeat center;
            background-size: contain;
            margin: 0 auto 40px;
            filter: drop-shadow(4px 10px 15px rgba(0,0,0,0.3));
            position: relative;
        }
        
        .certificate-seal::after {
            content: 'VERIFIED';
            position: absolute;
            bottom: -5px;
            left: 50%;
            transform: translateX(-50%) rotate(-5deg);
            background: var(--wax-red);
            color: white;
            padding: 4px 10px;
            font-family: 'Cinzel', serif;
            font-size: 10px;
            font-weight: 900;
            letter-spacing: 1px;
        }

        .score-box {
            border: 2px double var(--border-paper);
            padding: 50px;
            margin: 40px auto;
            max-width: 450px;
            background: rgba(0,0,0,0.02);
            position: relative;
        }

        .score-box::before, .score-box::after {
            content: '◈';
            position: absolute;
            color: var(--accent-gold-dark);
            font-size: 20px;
        }
        .score-box::before { top: 10px; left: 10px; }
        .score-box::after { bottom: 10px; right: 10px; }
    </style>
</head>
<body style="display: flex; flex-direction: column; min-height: 100vh; padding-bottom: 80px;">
    <jsp:include page="fragments/navbar.jsp" />

    <div class="container" style="max-width: 1000px; margin-top: 40px;">
        <div class="manuscript-card" style="text-align: center; padding: 100px 80px;">
            <div class="certificate-seal"></div>

            <span class="badge">Official Achievement Record</span>
            <h1 class="ink-title" style="font-size: 52px; margin: 15px 0;">Deed of Assessment</h1>
            
            <p class="handwritten" style="font-size: 28px; color: var(--ink-faded); margin-top: 20px;">
                "Your performance has been chronicled in the Great Archive."
            </p>

            <div class="score-box">
                <p style="font-family: 'Cinzel', serif; font-size: 11px; color: var(--ink-faded); margin-bottom: 20px; letter-spacing: 4px; font-weight: 900;">KNOWLEDGE VERIFIED</p>
                <div class="handwritten" style="font-size: 110px; line-height: 0.8; color: var(--ink-black); margin-bottom: 20px;">
                    ${score}<span style="font-size: 32px; opacity: 0.4; font-family: 'Libre Baskerville', serif; font-weight: 400; margin-left: 5px;"> / ${quiz.questions.size()}</span>
                </div>
                <div style="width: 80px; height: 1px; background: var(--border-paper); margin: 30px auto;"></div>
                <p style="font-family: 'Cinzel', serif; font-size: 10px; color: var(--ink-faded); letter-spacing: 2px; font-weight: 700;">OFFICIAL SCRIPTORIUM RANK</p>
            </div>

            <div style="margin-bottom: 70px;">
                <c:choose>
                    <c:when test="${score == quiz.questions.size()}">
                        <p class="handwritten" style="font-size: 34px; color: var(--ink-black);">Magnum Opus. A peerless sage has risen.</p>
                    </c:when>
                    <c:when test="${score >= quiz.questions.size() / 2}">
                        <p class="handwritten" style="font-size: 32px; color: var(--ink-black);">Distinction Earned. Your scholarship is honored.</p>
                    </c:when>
                    <c:otherwise>
                        <p class="handwritten" style="font-size: 30px; color: var(--ink-faded);">Persistence Granted. The scrolls remain your teacher.</p>
                    </c:otherwise>
                </c:choose>
            </div>

            <div style="display: flex; gap: 30px; justify-content: center; flex-wrap: wrap;">
                <a href="/user/dashboard" class="btn btn-primary" style="min-width: 300px; padding: 22px;">Return to Library</a>
                <a href="/user/dashboard" class="btn" style="min-width: 300px; padding: 22px; background: rgba(0,0,0,0.03); border: 1px solid var(--border-paper);">View All Records</a>
            </div>
        </div>
    </div>
    
    <footer style="margin-top: auto; padding: 60px 0; text-align: center; opacity: 0.6;">
        <p style="font-family: 'Cinzel', serif; font-size: 10px; letter-spacing: 4px; color: var(--ink-faded);">HERITAGE MANUSCRIPTS • PERFORMANCE DEED • EST. MMXIV</p>
    </footer>
</body>
</html>
