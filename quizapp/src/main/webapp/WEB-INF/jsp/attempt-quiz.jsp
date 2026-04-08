<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Attempt Quiz - ${quiz.title}</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <div id="errorBanner" class="alert alert-danger shadow-medium" style="width: auto; position: fixed; top: 30px; left: 50%; transform: translateX(-50%); z-index: 9999;">
        <span id="errorMessage"></span>
    </div>

    <nav class="navbar">
        <a href="/user/dashboard" class="navbar-brand">QuizMaster</a>
        <div class="nav-links">
            <div class="dropdown">
                <div class="dropdown-toggle">
                    <span style="background: var(--primary-gradient); color: white; width: 32px; height: 32px; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 14px;">
                        ${not empty user ? user.username.substring(0,1).toUpperCase() : 'U'}
                    </span>
                    <span>${not empty user ? user.username : 'Account'}</span>
                </div>
                <div class="dropdown-menu">
                    <a href="/user/dashboard" class="dropdown-item" style="color: var(--error-color);">⚠️ Exit Quiz</a>
                </div>
            </div>
        </div>
    </nav>

    <div class="container" style="max-width: 840px;">
        <div style="margin-bottom: 40px;">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px;">
                <div id="timer" class="shadow-soft" style="background: #FFF8E1; color: #FFA000; border: 1px solid rgba(255,160,0,0.2);">
                    ⏱️ <span id="time">10:00</span>
                </div>
                <div style="text-align: right;">
                    <span id="counter" style="font-weight: 800; font-size: 14px; text-transform: uppercase; color: var(--text-secondary);">Question 1 / ${quiz.questions.size()}</span>
                </div>
            </div>
            <div class="progress-bar">
                <div class="progress-fill" id="progress" style="width: 5%;"></div>
            </div>
        </div>

        <form action="/user/quiz/submit/${quiz.id}" method="post" id="quizForm">
            <c:forEach var="question" items="${quiz.questions}" varStatus="status">
                <div class="question-step" id="step-${status.index}" style="display: ${status.index == 0 ? 'block' : 'none'};">
                    <div class="card" style="margin-bottom: 32px; padding: 40px;">
                        <h2 style="font-size: 28px; line-height: 1.3; margin-bottom: 0;">${question.questionText}</h2>
                    </div>
                    
                    <div class="options-container" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                        <c:forEach var="option" items="${question.options}" varStatus="optStatus">
                            <label class="option-card" onclick="selectOption(this, ${status.index})">
                                <input type="radio" name="question_${question.id}" value="${option.id}" required 
                                       style="display: none;">
                                <div class="option-badge">
                                    ${optStatus.index == 0 ? 'A' : optStatus.index == 1 ? 'B' : optStatus.index == 2 ? 'C' : 'D'}
                                </div>
                                <span style="font-size: 16px;">${option.optionText}</span>
                            </label>
                        </c:forEach>
                    </div>
                </div>
            </c:forEach>

            <div style="display: flex; gap: 16px; margin-top: 48px;">
                <button type="button" id="prevBtn" class="btn" style="background: #F5F1EE; color: var(--text-secondary); flex: 1; display: none;" onclick="changeQuestion(-1)">Previous</button>
                <div style="flex: 2; display: flex; gap: 16px;">
                    <button type="button" id="nextBtn" class="btn btn-primary" style="flex: 1;" onclick="changeQuestion(1)">Next Question →</button>
                    <button type="submit" id="submitBtn" class="btn btn-primary" style="flex: 1; display: none; background: var(--success-color); box-shadow: 0 8px 20px rgba(0, 200, 83, 0.2);">Finish Quiz ✓</button>
                </div>
            </div>
        </form>
    </div>

    <script>
        let currentStep = 0;
        const totalSteps = <c:out value="${quiz.questions.size()}"/>;

        function showError(msg) {
            const banner = document.getElementById('errorBanner');
            document.getElementById('errorMessage').innerText = msg;
            banner.style.display = 'flex';
            setTimeout(() => { banner.style.display = 'none'; }, 3000);
        }

        function selectOption(label, questionIndex) {
            const container = label.closest('.options-container');
            container.querySelectorAll('.option-card').forEach(card => card.classList.remove('selected'));
            label.classList.add('selected');
            label.querySelector('input[type="radio"]').checked = true;
        }

        function changeQuestion(n) {
            if (n === 1) {
                const stepEl = document.getElementById('step-' + currentStep);
                const radios = stepEl.querySelectorAll('input[type="radio"]');
                let answered = false;
                for(let r of radios) if(r.checked) answered = true;
                if(!answered) {
                    showError('Oops! Please select an answer to continue.');
                    return;
                }
            }

            document.getElementById('step-' + currentStep).style.display = 'none';
            currentStep += n;
            document.getElementById('step-' + currentStep).style.display = 'block';
            updateUI();
        }

        function updateUI() {
            document.getElementById('prevBtn').style.display = currentStep === 0 ? 'none' : 'block';
            if (currentStep === totalSteps - 1) {
                document.getElementById('nextBtn').style.display = 'none';
                document.getElementById('submitBtn').style.display = 'block';
            } else {
                document.getElementById('nextBtn').style.display = 'block';
                document.getElementById('submitBtn').style.display = 'none';
            }
            const progress = ((currentStep + 1) / totalSteps) * 100;
            document.getElementById('progress').style.width = progress + '%';
            document.getElementById('counter').innerText = 'Question ' + (currentStep + 1) + ' / ' + totalSteps;
        }

        updateUI();
        let timeLeft = 600;
        const timerDisplay = document.getElementById('time');
        const countdown = setInterval(() => {
            if (timeLeft <= 0) {
                clearInterval(countdown);
                showError("Time's up! Submitting your answers...");
                setTimeout(() => { document.getElementById('quizForm').submit(); }, 2000);
            } else {
                let m = Math.floor(timeLeft / 60);
                let s = timeLeft % 60;
                timerDisplay.textContent = (m < 10 ? "0" : "") + m + ":" + (s < 10 ? "0" : "") + s;
            }
            timeLeft -= 1;
        }, 1000);
    </script>
        let timeLeft = 600; // 10 minutes in seconds
        const timerDisplay = document.getElementById('time');
        
        const countdown = setInterval(() => {
            if (timeLeft <= 0) {
                clearInterval(countdown);
                alert("Time's up! Your quiz will be submitted automatically.");
                document.getElementById('quizForm').submit();
            } else {
                let minutes = Math.floor(timeLeft / 60);
                let seconds = timeLeft % 60;
                timerDisplay.textContent = 
                    (minutes < 10 ? "0" : "") + minutes + ":" + 
                    (seconds < 10 ? "0" : "") + seconds;
            }
            timeLeft -= 1;
        }, 1000);
    </script>
</body>
</html>
