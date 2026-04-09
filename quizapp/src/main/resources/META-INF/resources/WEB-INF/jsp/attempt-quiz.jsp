<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Scholarly Trial - ${quiz.title}</title>
    <link rel="stylesheet" href="/css/styles.css">
    <style>
        .timer-seal {
            background: url('/images/parchment.png');
            background-blend-mode: multiply;
            background-color: var(--paper-bg);
            border: 2px solid var(--accent-gold-dark);
            padding: 25px;
            border-radius: 50%;
            width: 150px;
            height: 150px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            position: sticky;
            top: 120px;
            margin-top: 50px;
            transform: rotate(5deg);
        }
        
        .timer-seal::before {
            content: '';
            position: absolute;
            top: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 40px;
            height: 60px;
            background: rgba(142, 36, 36, 0.1);
            border: 1px dashed var(--wax-red);
            z-index: -1;
        }

        .scroll-flourish {
            font-size: 40px;
            color: var(--accent-gold-dark);
            opacity: 0.3;
            margin-bottom: 20px;
            display: block;
        }
    </style>
</head>
<body>
    <jsp:include page="fragments/navbar.jsp" />

    <div class="container" style="max-width: 1200px; margin-top: 40px; display: flex; gap: 80px; align-items: flex-start;">
        <div style="flex-grow: 1;">
            <div style="margin-bottom: 50px;">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px;">
                    <span class="badge" id="counter">Question 1 of ${quiz.questions.size()}</span>
                    <div class="handwritten" style="font-size: 24px;">Examine: ${quiz.title}</div>
                </div>
                <div style="height: 2px; background: var(--border-paper); position: relative; overflow: hidden;">
                    <div id="progress" style="height: 100%; background: var(--accent-gold-dark); width: 5%; transition: width 0.8s ease;"></div>
                </div>
            </div>

            <form action="/user/quiz/submit/${quiz.id}" method="post" id="quizForm">
                <c:forEach var="question" items="${quiz.questions}" varStatus="status">
                    <div class="question-step" id="step-${status.index}" style="display: ${status.index == 0 ? 'block' : 'none'};">
                        <div class="manuscript-card" style="padding: 80px; text-align: center; margin-bottom: 40px;">
                            <span class="scroll-flourish">❦</span>
                            <h2 style="font-size: 36px; line-height: 1.5; margin: 0; color: var(--ink-black); font-family: 'Libre Baskerville', serif; font-weight: 400; font-style: italic; text-transform: none; letter-spacing: 0;">
                                "${question.questionText}"
                            </h2>
                            <div style="margin-top: 40px;" class="handwritten">Consider your choice wisely...</div>
                        </div>
                        
                        <div class="options-grid" style="display: grid; grid-template-columns: 1fr 1fr; gap: 25px;">
                            <c:forEach var="option" items="${question.options}" varStatus="optStatus">
                                <label class="option-card" onclick="selectOption(this, ${status.index})" style="min-height: 80px; padding: 25px 40px;">
                                    <input type="radio" name="question_${question.id}" value="${option.id}" required 
                                           style="display: none;">
                                    <div class="option-badge" style="margin-right: 20px;">
                                        ${optStatus.index == 0 ? 'Ⅰ' : optStatus.index == 1 ? 'Ⅱ' : optStatus.index == 2 ? 'Ⅲ' : 'Ⅳ'}
                                    </div>
                                    <span style="font-size: 19px; font-weight: 500; font-style: italic; color: var(--ink-black);">${option.optionText}</span>
                                </label>
                            </c:forEach>
                        </div>
                    </div>
                </c:forEach>

                <div style="display: flex; gap: 30px; margin-top: 60px; margin-bottom: 100px;">
                    <button type="button" id="prevBtn" class="btn" style="flex: 1; display: none; background: rgba(0,0,0,0.03); border: 1px solid var(--border-paper);" onclick="changeQuestion(-1)">Previous Query</button>
                    <div style="flex: 2; display: flex; gap: 30px;">
                        <button type="button" id="nextBtn" class="btn btn-primary" style="flex: 1;" onclick="changeQuestion(1)">Next Query</button>
                        <button type="submit" id="submitBtn" class="btn btn-primary" style="flex: 1; display: none; background: var(--wax-red); color: white;">Submit Manuscript</button>
                    </div>
                </div>
            </form>
        </div>

        <div class="timer-seal">
            <span style="font-family: 'Cinzel', serif; font-size: 10px; color: var(--ink-faded); letter-spacing: 2px; font-weight: 800;">Sand Glass</span>
            <span id="time" class="handwritten" style="font-size: 42px; color: var(--ink-black); margin: 5px 0;">10:00</span>
            <div style="width: 30px; height: 1px; background: var(--accent-gold-dark); margin-bottom: 5px;"></div>
            <span style="font-size: 9px; font-family: 'Cinzel', serif; color: var(--ink-faded); letter-spacing: 1px;">Remaining</span>
        </div>
    </div>

    <div id="errorBanner" style="position: fixed; top: 40px; left: 50%; transform: translateX(-50%); z-index: 9999; display: none; background: var(--wax-red); color: white; padding: 18px 45px; border-radius: 0; font-family: 'Cinzel', serif; font-weight: 800; box-shadow: 0 15px 40px rgba(0,0,0,0.2); border: 1px solid rgba(255,255,255,0.1); transform: rotate(-1deg);">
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
            const container = label.closest('.options-grid');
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
                    showError('SELECT A PATH TO REVEAL THE NEXT TRUTH.');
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
            document.getElementById('counter').innerText = 'Question ' + (currentStep + 1) + ' of ' + totalSteps;
        }

        updateUI();
        let timeLeft = 600;
        const timerDisplay = document.getElementById('time');
        const countdown = setInterval(() => {
            if (timeLeft <= 0) {
                clearInterval(countdown);
                showError("THE SANDS OF TIME HAVE RUN OUT.");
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
