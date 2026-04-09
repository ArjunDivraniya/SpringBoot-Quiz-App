<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Inspect Manuscript - ${quiz.title}</title>
    <link rel="stylesheet" href="/css/styles.css">
    <style>
        .lesson-record {
            padding: 40px;
            border-bottom: 1px dotted var(--border-paper);
            transition: background 0.4s ease;
        }
        .lesson-record:hover {
            background: rgba(0,0,0,0.02);
        }
        .correct-indicator {
            font-family: 'Cinzel', serif;
            font-size: 10px;
            font-weight: 900;
            color: var(--accent-gold-dark);
            letter-spacing: 1px;
            border: 1px solid var(--accent-gold-dark);
            padding: 2px 8px;
            margin-left: auto;
        }
    </style>
</head>
<body>
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container" style="max-width: 1000px; margin-top: 40px;">
        <div class="manuscript-card" style="padding: 100px 80px;">
            <div style="position: absolute; top: 50px; right: 50px; transform: rotate(15deg); opacity: 0.3; pointer-events: none;">
                <div style="width: 120px; height: 120px; border: 4px double var(--accent-gold-dark); border-radius: 50%; display: flex; align-items: center; justify-content: center; text-align: center; font-family: 'Cinzel', serif; font-size: 10px; color: var(--accent-gold-dark); font-weight: 900; line-height: 1.2;">
                    OFFICIALLY<br>CHRONICLED
                </div>
            </div>
            
            <header style="margin-bottom: 70px;">
                <span class="badge">Manuscript Inspection</span>
                <h1 class="ink-title" style="font-size: 48px; margin: 15px 0;">${quiz.title}</h1>
                <p class="handwritten" style="font-size: 24px; opacity: 0.9;">"${quiz.description}"</p>
                <div style="width: 100%; height: 1px; background: var(--border-paper); margin-top: 40px;"></div>
            </header>

            <div class="records-list">
                <c:forEach var="question" items="${quiz.questions}" varStatus="status">
                    <div class="lesson-record">
                        <div style="margin-bottom: 20px;">
                            <span style="font-family: 'Cinzel', serif; font-weight: 900; color: var(--accent-gold-dark); font-size: 12px; letter-spacing: 2px;">INQUIRY #${status.index + 1}</span>
                        </div>
                        <h3 style="font-size: 26px; font-family: 'Libre Baskerville', serif; font-style: italic; margin-bottom: 30px; color: var(--ink-black); line-height: 1.5; font-weight: 400;">
                            "${question.questionText}"
                        </h3>
                        
                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                            <c:forEach var="option" items="${question.options}">
                                <div style="padding: 20px 25px; border: 1px solid ${option.isCorrect ? 'var(--accent-gold-dark)' : 'var(--border-paper)'}; background: ${option.isCorrect ? 'rgba(198, 167, 94, 0.05)' : 'rgba(0,0,0,0.02)'}; display: flex; align-items: center; gap: 15px;">
                                    <div style="width: 10px; height: 10px; border-radius: 50%; background: ${option.isCorrect ? 'var(--accent-gold-dark)' : 'transparent'}; border: 1px solid ${option.isCorrect ? 'transparent' : 'var(--border-paper)'};"></div>
                                    <span style="font-size: 15px; font-style: italic; color: ${option.isCorrect ? 'var(--ink-black)' : 'var(--ink-faded)'}">${option.optionText}</span>
                                    <c:if test="${option.isCorrect}">
                                        <span class="correct-indicator">TRUE PATH</span>
                                    </c:if>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <div style="margin-top: 70px; display: flex; gap: 30px;">
                <a href="/admin/dashboard" class="btn" style="flex: 1; background: rgba(0,0,0,0.03); border: 1px solid var(--border-paper); text-align: center; text-decoration: none;">Back to Archives</a>
                <a href="/admin/quiz/edit/${quiz.id}" class="btn btn-primary" style="flex: 1.5; text-align: center; text-decoration: none;">Refine This Manuscript</a>
            </div>
        </div>
    </div>
</body>
</html>
