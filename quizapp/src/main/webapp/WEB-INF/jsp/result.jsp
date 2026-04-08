<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Quiz Result - Online Quiz System</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <div class="container" style="max-width: 550px; text-align: center; margin-top: 80px;">
        <div class="card" style="padding: 60px 40px; position: relative; overflow: visible;">
            <div style="background: var(--primary-gradient); width: 120px; height: 120px; border-radius: 50%; border: 8px solid white; box-shadow: var(--shadow-medium); display: flex; flex-direction: column; align-items: center; justify-content: center; margin: -100px auto 40px; color: white;">
                <div style="font-size: 11px; font-weight: 800; opacity: 0.9; letter-spacing: 1px;">SCORE</div>
                <div style="font-size: 42px; font-weight: 800; line-height: 1;">${score}</div>
                <div style="font-size: 11px; font-weight: 800; opacity: 0.9;">/ ${total}</div>
            </div>

            <h1 style="font-size: 36px; margin-bottom: 8px; letter-spacing: -1.5px;">Amazing Work! 🎉</h1>
            <p style="color: var(--text-secondary); font-size: 16px; margin-bottom: 32px;">You've mastered the <strong>${quiz.title}</strong> challenge.</p>
            
            <div style="background: var(--bg-color); padding: 24px; border-radius: var(--radius-md); border: 1px solid rgba(255, 122, 0, 0.1); margin-bottom: 40px; display: flex; justify-content: space-between; align-items: center;">
                <div style="text-align: left;">
                    <p style="color: var(--text-secondary); font-size: 12px; font-weight: 800; text-transform: uppercase; margin-bottom: 4px;">Precision</p>
                    <p style="font-size: 20px; font-weight: 800; color: var(--primary-color); margin: 0;">
                        <c:out value="${ (score * 100.0) / total }"/>% Accuracy
                    </p>
                </div>
                <div style="text-align: right;">
                    <p style="color: var(--text-secondary); font-size: 12px; font-weight: 800; text-transform: uppercase; margin-bottom: 4px;">Performance</p>
                    <p style="font-size: 20px; font-weight: 800; color: var(--success-color); margin: 0;">
                        ${score == total ? 'Perfect' : score > total/2 ? 'Great' : 'Keep Going'}
                    </p>
                </div>
            </div>
            
            <div style="display: flex; gap: 16px;">
                <a href="/user/dashboard" class="btn btn-primary" style="flex: 1; padding: 16px;">Back to Dashboard</a>
            </div>
        </div>
    </div>
</body>
</html>
