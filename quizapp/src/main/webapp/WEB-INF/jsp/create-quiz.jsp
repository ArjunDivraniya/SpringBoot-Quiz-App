<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Etch New Manuscript - Admin Archive</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container" style="max-width: 950px; margin-top: 60px;">
        <div style="margin-bottom: 50px;">
            <div class="badge" style="margin-bottom: 15px;">Royal Scriptorium</div>
            <h1 class="text-glow" style="font-size: 42px; letter-spacing: -1px;">ETCH NEW MANUSCRIPT</h1>
            <p style="color: var(--text-secondary); font-style: italic; opacity: 0.8;">"Crafting the trials that will define the next generation of scholars."</p>
        </div>

        <div class="card" style="margin-bottom: 100px;">
            <form action="/admin/quiz/create" method="post" id="quizForm">
                <div style="margin-bottom: 40px; border-bottom: 1px solid var(--border-gold); padding-bottom: 40px;">
                    <div style="margin-bottom: 25px;">
                        <label style="display: block; font-family: 'Cinzel', serif; font-weight: 700; margin-bottom: 12px; color: var(--accent-gold); letter-spacing: 2px; font-size: 12px;">MANUSCRIPT TITLE</label>
                        <input type="text" name="title" class="form-control" placeholder="The Tome of Knowledge..." required>
                    </div>
                    <div>
                        <label style="display: block; font-family: 'Cinzel', serif; font-weight: 700; margin-bottom: 12px; color: var(--accent-gold); letter-spacing: 2px; font-size: 12px;">PROLOGUE (DESCRIPTION)</label>
                        <textarea name="description" class="form-control" rows="3" placeholder="What secrets shall this scroll reveal?" required></textarea>
                    </div>
                </div>

                <div id="questionsContainer">
                    <!-- Lessons will be dynamically injected -->
                </div>

                <div style="display: flex; gap: 20px; margin-top: 50px;">
                    <button type="button" class="btn" style="background: rgba(255,255,255,0.03); color: var(--accent-gold); border: 1px solid var(--border-gold);" onclick="addQuestion()">◈ ADD NEW LESSON</button>
                    <button type="submit" class="btn btn-primary" style="flex-grow: 1;">◈ SEAL AND ARCHIVE MANUSCRIPT</button>
                    <a href="/admin/dashboard" class="btn" style="background: transparent; color: var(--text-secondary); border: 1px solid rgba(255,255,255,0.1);">DISCARD DRAFT</a>
                </div>
            </form>
        </div>
    </div>

    <script>
        let questionCount = 0;

        function addQuestion() {
            const container = document.getElementById('questionsContainer');
            const qDiv = document.createElement('div');
            qDiv.className = 'card';
            qDiv.style.marginTop = '30px';
            qDiv.style.background = 'rgba(0,0,0,0.2)';
            qDiv.style.borderStyle = 'dashed';
            qDiv.innerHTML = `
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px;">
                    <h3 style="margin: 0; font-size: 20px; letter-spacing: 2px;">LESSON #${questionCount + 1}</h3>
                    <button type="button" class="btn" style="padding: 8px 15px; font-size: 11px; background: var(--error-ruby);" onclick="this.parentElement.parentElement.remove()">EXPUNGE</button>
                </div>
                <div style="margin-bottom: 25px;">
                    <label style="display: block; font-weight: 700; margin-bottom: 10px; color: var(--text-secondary); font-size: 12px; letter-spacing: 1px;">THE INQUIRY</label>
                    <input type="text" name="questions[${questionCount}].questionText" class="form-control" placeholder="Pose your question here..." required>
                </div>
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    ${[0,1,2,3].map(i => `
                        <div class="option-card" style="cursor: default; padding: 15px;">
                            <input type="radio" name="questions[${questionCount}].correctOptionIndex" value="${i}" required>
                            <input type="text" name="questions[${questionCount}].options[${i}].optionText" class="form-control" style="background: transparent; border: none; border-bottom: 1px solid var(--border-gold); padding: 5px; font-size: 14px;" placeholder="Cipher ${String.fromCharCode(65+i)}" required>
                        </div>
                    `).join('')}
                </div>
            `;
            container.appendChild(qDiv);
            questionCount++;
            window.scrollTo({ top: qDiv.offsetTop - 100, behavior: 'smooth' });
        }

        // Add first question by default
        addQuestion();
    </script>
</body>
</html>
