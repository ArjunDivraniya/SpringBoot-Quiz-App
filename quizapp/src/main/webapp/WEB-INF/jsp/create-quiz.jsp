<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Create Quiz - Online Quiz System</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <nav class="navbar">
        <div class="navbar-container">
            <a href="/admin/dashboard" class="navbar-brand">QuizMaster Admin</a>
            <div class="nav-links">
                <div class="dropdown">
                    <div class="dropdown-toggle">
                        <span style="background: var(--primary-gradient); color: white; width: 32px; height: 32px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 14px;">
                            A
                        </span>
                        <span>Admin Panel</span>
                    </div>
                    <div class="dropdown-menu">
                        <a href="/admin/dashboard" class="dropdown-item">📊 Management</a>
                        <a href="/admin/results" class="dropdown-item">📈 Performance</a>
                        <div class="dropdown-divider"></div>
                        <a href="/logout" class="dropdown-item" style="color: var(--error-color);">🚪 Logout</a>
                    </div>
                </div>
            </div>
        </div>
    </nav>

    <div class="container" style="max-width: 840px;">
        <div style="margin-bottom: 40px; display: flex; justify-content: space-between; align-items: flex-end;">
            <div>
                <span style="background: #FFE8D6; color: var(--primary-color); padding: 6px 16px; border-radius: 50px; font-size: 13px; font-weight: 800; text-transform: uppercase; margin-bottom: 16px; display: inline-block;">Creator Studio</span>
                <h1 style="font-size: 42px; margin-bottom: 8px; letter-spacing: -1.5px;">New Assessment</h1>
                <p style="color: var(--text-secondary); font-size: 18px;">Build your quiz with custom questions and answers.</p>
            </div>
            <a href="/admin/dashboard" style="color: var(--text-secondary); text-decoration: none; font-weight: 700; margin-bottom: 8px;">Cancel</a>
        </div>

        <form action="/admin/quiz/create" method="post" id="quizForm">
            <div class="card" style="margin-bottom: 40px; border-top: 6px solid var(--primary-color);">
                <div style="margin-bottom: 24px;">
                    <label style="display: block; font-weight: 700; margin-bottom: 8px; color: var(--text-secondary);">Quiz Title</label>
                    <input type="text" name="title" class="form-control" placeholder="e.g., General Knowledge 101" required>
                </div>
                <div>
                    <label style="display: block; font-weight: 700; margin-bottom: 8px; color: var(--text-secondary);">Description</label>
                    <textarea name="description" class="form-control" rows="3" placeholder="What should students know about this quiz?"></textarea>
                </div>
            </div>

            <div id="questionsContainer">
                <!-- Initial question will be added by JS -->
            </div>

            <div style="display: flex; gap: 16px; margin-top: 32px;">
                <button type="button" class="btn" style="background: #E0E7FF; color: var(--primary-color); flex: 1;" onclick="addQuestion()">+ Add Next Question</button>
                <button type="submit" class="btn btn-primary" style="flex: 2; padding: 16px;">Publish Quiz Now</button>
            </div>
        </form>
    </div>

    <script>
        let questionCount = 0;

        function addQuestion() {
            const container = document.getElementById('questionsContainer');
            const qDiv = document.createElement('div');
            qDiv.className = 'card';
            qDiv.style.borderLeft = '6px solid var(--primary-color)';
            
            let optionsHtml = '';
            const letters = ['A', 'B', 'C', 'D'];
            for (let i = 0; i < 4; i++) {
                const letter = letters[i];
                const isChecked = i === 0 ? 'checked' : '';
                const isCorrectVal = i === 0 ? 'true' : 'false';
                
                optionsHtml += `
                    <div style="display: flex; align-items: center; gap: 12px; background: #F9FAFB; padding: 12px; border-radius: 12px; border: 1px solid #E5E7EB;">
                        <input type="radio" name="q_radio_\${questionCount}" value="\${i}" \${isChecked} onclick="setCorrect(\${questionCount}, \${i})" style="width: 20px; height: 20px; accent-color: var(--primary-color);">
                        <input type="hidden" name="questions[\${questionCount}].options[\${i}].isCorrect" id="q\${questionCount}o\${i}" value="\${isCorrectVal}">
                        <input type="text" name="questions[\${questionCount}].options[\${i}].optionText" class="form-control" placeholder="Option \${letter}" style="background: white; border-width: 1px;" required>
                    </div>
                `;
            }

            qDiv.innerHTML = `
                <div style="display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 24px;">
                    <h3 style="margin: 0; font-size: 18px;">Question \${questionCount + 1}</h3>
                    <button type="button" class="btn" style="padding: 4px 8px; font-size: 12px; color: var(--error-color);" onclick="this.closest('.card').remove()">Remove</button>
                </div>
                <div class="form-group">
                    <label>Question Prompt</label>
                    <input type="text" name="questions[\${questionCount}].questionText" class="form-control" placeholder="Type your question here..." required>
                </div>
                <div class="form-group">
                    <label style="margin-bottom: 16px;">Options (Select the correct one)</label>
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                        \${optionsHtml}
                    </div>
                </div>
            `;
            container.appendChild(qDiv);
            questionCount++;
        }

        function setCorrect(qIndex, oIndex) {
            for(let i=0; i<4; i++) {
                const el = document.getElementById(`q${qIndex}o${i}`);
                if(el) el.value = "false";
            }
            const correctEl = document.getElementById(`q${qIndex}o${oIndex}`);
            if(correctEl) correctEl.value = "true";
        }

        // Add first question on load
        window.onload = addQuestion;
    </script>
</body>
</html>
