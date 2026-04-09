<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Refine Manuscript - ${quiz.title}</title>
    <link rel="stylesheet" href="/css/styles.css">
    <style>
        .question-card-admin {
            background: rgba(0,0,0,0.02);
            border: 1px dashed var(--border-paper);
            padding: 40px;
            margin-bottom: 40px;
            position: relative;
            transform: rotate(-0.3deg);
        }
        .question-card-admin:nth-child(even) {
            transform: rotate(0.2deg);
        }
    </style>
</head>
<body>
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container" style="max-width: 1000px; margin-top: 40px;">
        <div class="manuscript-card" style="padding: 80px;">
            <header style="margin-bottom: 60px; text-align: center;">
                <span class="badge">Master Revision</span>
                <h1 class="ink-title" style="font-size: 42px; margin: 15px 0;">Refine Assessment</h1>
                <p class="handwritten" style="font-size: 24px; opacity: 0.85;">"Update the sacred record with new insights and corrections."</p>
                <div style="width: 100px; height: 1px; background: var(--border-paper); margin: 30px auto;"></div>
            </header>

            <form action="/admin/quiz/update/${quiz.id}" method="post">
                <div style="margin-bottom: 50px;">
                    <div style="margin-bottom: 30px;">
                        <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 900; color: var(--ink-faded); margin-bottom: 15px; display: block; letter-spacing: 2px;">MANUSCRIPT TITLE</label>
                        <input type="text" name="title" class="form-control" style="font-size: 22px; font-style: italic;" value="${quiz.title}" required>
                    </div>
                    <div style="margin-bottom: 30px;">
                        <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 900; color: var(--ink-faded); margin-bottom: 15px; display: block; letter-spacing: 2px;">CHRONICLE SUMMARY</label>
                        <textarea name="description" class="form-control" rows="3" required>${quiz.description}</textarea>
                    </div>
                </div>

                <div id="questionsContainer">
                    <div style="display: flex; align-items: center; gap: 20px; margin-bottom: 40px;">
                        <h2 class="ink-title" style="font-size: 24px; margin: 0; white-space: nowrap;">Active Inquiry Index</h2>
                        <div style="height: 1px; flex-grow: 1; background: var(--border-paper);"></div>
                    </div>
                    
                    <c:forEach var="question" items="${quiz.questions}" varStatus="status">
                        <div class="question-card-admin">
                            <input type="hidden" name="questions[${status.index}].id" value="${question.id}">
                            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px;">
                                <span style="font-family: 'Cinzel', serif; font-weight: 900; font-size: 13px; color: var(--accent-gold-dark); letter-spacing: 1px;">INQUIRY #${status.index + 1}</span>
                            </div>
                            <div style="margin-bottom: 25px;">
                                <input type="text" name="questions[${status.index}].questionText" class="form-control" style="font-style: italic;" value="${question.questionText}" required>
                            </div>
                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                                <c:forEach var="option" items="${question.options}" varStatus="optStatus">
                                    <div style="position: relative;">
                                        <input type="hidden" name="questions[${status.index}].options[${optStatus.index}].id" value="${option.id}">
                                        <input type="text" name="questions[${status.index}].options[${optStatus.index}].optionText" class="form-control" style="padding-left: 50px; font-size: 15px; font-style: italic;" value="${option.optionText}" required>
                                        <input type="radio" name="questions[${status.index}].correctAnswer" value="${optStatus.index}" style="position: absolute; left: 15px; top: 50%; transform: translateY(-50%); accent-color: var(--accent-gold-dark);" ${option.isCorrect ? 'checked' : ''} onclick="updateCorrect(${status.index}, ${optStatus.index})">
                                        <input type="hidden" name="questions[${status.index}].options[${optStatus.index}].isCorrect" value="${option.isCorrect}" id="correct_${status.index}_${optStatus.index}">
                                    </div>
                                </c:forEach>
                            </div>
                        </div>
                    </c:forEach>
                </div>

                <div style="display: flex; gap: 30px; margin-top: 60px;">
                    <a href="/admin/dashboard" class="btn" style="flex: 1; background: rgba(0,0,0,0.03); border: 1px solid var(--border-paper); text-align: center; text-decoration: none;">Abandon Changes</a>
                    <button type="submit" class="btn btn-primary" style="flex: 2;">Seal All Revisions</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function updateCorrect(questionIdx, optionIdx) {
            for(let i=0; i<4; i++) {
                const el = document.getElementById('correct_' + questionIdx + '_' + i);
                if(el) el.value = (i === optionIdx) ? 'true' : 'false';
            }
        }
    </script>
</body>
</html>
