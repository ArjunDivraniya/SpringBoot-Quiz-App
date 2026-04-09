<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sacred Trial - ${quiz.title}</title>
    <link rel="stylesheet" href="/css/styles.css">
    <style>
        .premium-scroll {
            background: #2C1B12;
            border-left: 15px solid #8B6F3D;
            border-right: 15px solid #8B6F3D;
            padding: 50px 70px;
            margin: 40px 0;
            box-shadow: 0 30px 60px rgba(0,0,0,0.8);
            position: relative;
        }
        .scroll-cap {
            position: absolute;
            height: 24px;
            left: -15px;
            right: -15px;
            background: linear-gradient(90deg, #5D4037, #8B6F3D, #5D4037);
            border-radius: 12px;
            border: 1px solid rgba(212, 175, 55, 0.3);
        }
        .cap-top { top: -12px; }
        .cap-bottom { bottom: -12px; }
        
        .timer-seal {
            background: #1A120B;
            border: 2px solid var(--accent-gold);
            width: 110px;
            height: 110px;
            border-radius: 50%;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 30px rgba(212,175,55,0.1);
            position: sticky;
            top: 100px;
        }
    </style>
</head>
<body>
    <jsp:include page="fragments/navbar.jsp" />

    <div class="container" style="max-width: 1000px; margin-top: 60px; display: flex; gap: 40px; align-items: flex-start;">
        <div style="flex-grow: 1;">
            <div style="margin-bottom: 50px;">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
                    <div class="badge" id="counter">LESSON I OF ${quiz.questions.size()}</div>
                    <div style="font-family: 'Cinzel', serif; color: var(--text-secondary); letter-spacing: 2px; font-size: 13px;">SACRED TRIAL: ${quiz.title}</div>
                </div>
                <div class="progress-bar" style="height: 4px; background: rgba(255,255,255,0.05); border: 1px solid rgba(212,175,55,0.1);">
                    <div class="progress-fill text-glow" id="progress" style="width: 5%; background: var(--accent-gold); box-shadow: 0 0 15px var(--accent-gold);"></div>
                </div>
            </div>

            <form action="/user/quiz/submit/${quiz.id}" method="post" id="quizForm">
                <c:forEach var="question" items="${quiz.questions}" varStatus="status">
                    <div class="question-step" id="step-${status.index}" style="display: ${status.index == 0 ? 'block' : 'none'};">
                        <div class="premium-scroll">
                            <div class="scroll-cap cap-top"></div>
                            <h2 class="text-glow" style="font-size: 30px; line-height: 1.4; margin-bottom: 0; color: var(--text-primary); text-align: center; font-family: 'Spectral', serif; font-weight: 500; font-style: italic; text-transform: none; letter-spacing: 0;">
                                "${question.questionText}"
                            </h2>
                            <div class="scroll-cap cap-bottom"></div>
                        </div>
                        
                        <div class="options-container" style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                            <c:forEach var="option" items="${question.options}" varStatus="optStatus">
                                <label class="option-card" onclick="selectOption(this, ${status.index})">
                                    <input type="radio" name="question_${question.id}" value="${option.id}" required 
                                           style="display: none;">
                                    <div class="option-badge">
                                        ${optStatus.index == 0 ? 'A' : optStatus.index == 1 ? 'B' : optStatus.index == 2 ? 'C' : 'D'}
                                    </div>
                                    <span style="font-size: 17px; font-weight: 600; color: var(--text-primary);">${option.optionText}</span>
                                </label>
                            </c:forEach>
                        </div>
                    </div>
                </c:forEach>

                <div style="display: flex; gap: 20px; margin-top: 60px; margin-bottom: 80px;">
                    <button type="button" id="prevBtn" class="btn" style="flex: 1; display: none; background: rgba(255,255,255,0.05); color: var(--text-secondary); border: 1px solid var(--border-gold);" onclick="changeQuestion(-1)">PREVIOUS</button>
                    <div style="flex: 2; display: flex; gap: 20px;">
                        <button type="button" id="nextBtn" class="btn btn-primary" style="flex: 1;" onclick="changeQuestion(1)">NEXT STEP</button>
                        <button type="submit" id="submitBtn" class="btn btn-primary" style="flex: 1; display: none; background: var(--gold-gradient);">SEAL AND SUBMIT</button>
                    </div>
                </div>
            </form>
        </div>

        <div class="timer-seal">
            <span style="font-family: 'Cinzel', serif; font-size: 11px; color: var(--accent-gold); letter-spacing: 2px;">TIME</span>
            <span id="time" style="font-size: 24px; font-weight: 900; color: var(--text-primary); font-family: 'Spectral', serif;">10:00</span>
            <div style="width: 30px; height: 1px; background: var(--accent-gold); margin: 5px 0;"></div>
            <span style="font-family: 'Cinzel', serif; font-size: 9px; color: var(--text-secondary);">REMAINING</span>
        </div>
    </div>

    <div id="errorBanner" class="alert" style="position: fixed; top: 30px; left: 50%; transform: translateX(-50%); z-index: 9999; display: none; background: #8E2424; color: white; padding: 15px 30px; border: 1px solid var(--accent-gold); font-family: 'Cinzel', serif; letter-spacing: 1px;">
        <span id="errorMessage"></span>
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
                    showError('PLEASE SELECT AN ANSWER TO CONTINUE.');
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
            document.getElementById('counter').innerText = 'LESSON ' + (currentStep + 1) + ' OF ' + totalSteps;
        }

        updateUI();
        let timeLeft = 600;
        const timerDisplay = document.getElementById('time');
        const countdown = setInterval(() => {
            if (timeLeft <= 0) {
                clearInterval(countdown);
                showError("TIME EXPIRED. SUBMITTING ARCHIVE...");
                setTimeout(() => { document.getElementById('quizForm').submit(); }, 2000);
            } else {
                let m = Math.floor(timeLeft / 60);
                let s = timeLeft % 60;
                timerDisplay.textContent = (m < 10 ? "0" : "") + m + ":" + (s < 10 ? "0" : "") + s;
            }
            timeLeft -= 1;
        }, 1000);
    </script>
</body>
</html>
