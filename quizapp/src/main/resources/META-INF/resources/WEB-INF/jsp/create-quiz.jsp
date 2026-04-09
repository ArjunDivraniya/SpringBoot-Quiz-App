<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Pen New Record - Archive Master</title>
    <link rel="stylesheet" href="/css/styles.css">
    <style>
        .question-card-admin {
            background: rgba(0,0,0,0.02);
            border: 1px dashed var(--border-paper);
            padding: 40px;
            margin-bottom: 40px;
            position: relative;
            transform: rotate(-0.5deg);
        }
        .question-card-admin:nth-child(even) {
            transform: rotate(0.4deg);
        }
    </style>
</head>
<body>
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container" style="max-width: 1000px; margin-top: 40px;">
        <div class="manuscript-card" style="padding: 80px;">
            <header style="margin-bottom: 60px; text-align: center;">
                <span class="badge">Curator Scriptorium</span>
                <h1 class="ink-title" style="font-size: 42px; margin: 15px 0;">Compose New Manuscript</h1>
                <p class="handwritten" style="font-size: 24px; opacity: 0.85;">"Draft and publish your assessment for the seekers of truth."</p>
                <div style="width: 100px; height: 1px; background: var(--border-paper); margin: 30px auto;"></div>
            </header>

            <form action="/admin/quiz/create" method="post" id="quizForm">
                <div style="margin-bottom: 50px;">
                    <div style="margin-bottom: 30px;">
                        <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 900; color: var(--ink-faded); margin-bottom: 15px; display: block; letter-spacing: 2px;">MANUSCRIPT TITLE</label>
                        <input type="text" name="title" class="form-control" style="font-size: 22px; font-style: italic;" placeholder="Identify this record..." required>
                    </div>
                    <div style="margin-bottom: 30px;">
                        <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 900; color: var(--ink-faded); margin-bottom: 15px; display: block; letter-spacing: 2px;">PREFACE / DESCRIPTION</label>
                        <textarea name="description" class="form-control" rows="3" placeholder="A brief introduction for the seeker..." required></textarea>
                    </div>
                </div>

                <div id="questionsContainer">
                    <div style="display: flex; align-items: center; gap: 20px; margin-bottom: 40px;">
                        <h2 class="ink-title" style="font-size: 24px; margin: 0; white-space: nowrap;">Inquiry Steps</h2>
                        <div style="height: 1px; flex-grow: 1; background: var(--border-paper);"></div>
                    </div>
                    <!-- Dynamic Questions Injection -->
                </div>

                <div style="display: flex; gap: 30px; margin-top: 60px;">
                    <button type="button" class="btn" style="flex: 1; background: rgba(0,0,0,0.03); border: 1px solid var(--border-paper);" onclick="addQuestion()">
                        🖋️ Add New Inquiry
                    </button>
                    <button type="submit" class="btn btn-primary" style="flex: 1.5;">Publish Record</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        let questionCount = 0;

        function addQuestion() {
            const container = document.getElementById('questionsContainer');
            const questionDiv = document.createElement('div');
            questionDiv.className = 'question-card-admin';
            
            // ESCAPED template literal variables to prevent JSP/EL crashes (\${})
            questionDiv.innerHTML = `
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px;">
                    <span style="font-family: 'Cinzel', serif; font-weight: 900; font-size: 13px; color: var(--accent-gold-dark); letter-spacing: 1px;">INQUIRY #\${questionCount + 1}</span>
                    <button type="button" style="background: none; border: none; color: var(--wax-red); cursor: pointer; opacity: 0.5;" onmouseover="this.style.opacity=1" onmouseout="this.style.opacity=0.5" onclick="this.parentElement.parentElement.remove()">
                        Purge
                    </button>
                </div>
                <div style="margin-bottom: 25px;">
                    <input type="text" name="questions[\${questionCount}].questionText" class="form-control" style="font-style: italic;" placeholder="Pose the question..." required>
                </div>
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                    \${[0,1,2,3].map(i => \`
                        <div style="position: relative;">
                            <input type="text" name="questions[\${questionCount}].options[\${i}].optionText" class="form-control" style="padding-left: 50px; font-size: 15px; font-style: italic;" placeholder="Truth Path \${i+1}" required>
                            <input type="radio" name="correctAnswer_\${questionCount}" value="\${i}" style="position: absolute; left: 15px; top: 50%; transform: translateY(-50%); accent-color: var(--accent-gold-dark);" \${i===0?'checked':''} required>
                            <input type="hidden" name="questions[\${questionCount}].options[\${i}].isCorrect" value="\${i===0?'true':'false'}" id="correct_\${questionCount}_\${i}">
                        </div>
                    \`).join('')}
                </div>
            \`;
            container.appendChild(questionDiv);

            // Sync logic
            const currentQ = questionCount;
            const radios = questionDiv.querySelectorAll(\`input[name="correctAnswer_\${currentQ}"]\`);
            radios.forEach(radio => {
                radio.addEventListener('change', () => {
                    for(let j=0; j<4; j++) {
                        document.getElementById(\`correct_\${currentQ}_\${j}\`).value = (radio.value == j) ? 'true' : 'false';
                    }
                });
            });

            questionCount++;
        }

        // Initialize first question
        addQuestion();
    </script>
</body>
</html>
