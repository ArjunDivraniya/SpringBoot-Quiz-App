<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Authorize Entry - Heritage Manuscripts</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body style="display: flex; align-items: center; justify-content: center; min-height: 100vh; padding: 40px;">
    <div class="container" style="max-width: 580px; padding: 0;">
        <div style="text-align: center; margin-bottom: 20px;">
            <span class="badge">Official Entrance</span>
            <h1 class="ink-title" style="font-size: 48px; margin: 10px 0;">Library Portal</h1>
            <p class="handwritten" style="font-size: 24px; opacity: 0.8;">"Pen your name to access the wisdom within."</p>
        </div>

        <div class="manuscript-card">
            <c:if test="${not empty param.error}">
                <div style="background: rgba(142, 36, 36, 0.05); border-left: 4px solid var(--wax-red); color: var(--wax-red); padding: 20px; margin-bottom: 40px; font-family: 'Cinzel', serif; font-size: 13px; font-weight: 700;">
                    ⚠️ ACCESS DENIED: INVALID CREDENTIALS.
                </div>
            </c:if>
            <c:if test="${param.logout != null}">
                <div style="background: rgba(90, 60, 30, 0.05); border-left: 4px solid var(--accent-gold-dark); color: var(--accent-gold-dark); padding: 20px; margin-bottom: 40px; font-family: 'Cinzel', serif; font-size: 13px; font-weight: 700;">
                    📜 SESSION CONCLUDED SECURELY.
                </div>
            </c:if>

            <form action="/login" method="post">
                <div style="margin-bottom: 35px;">
                    <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 800; color: var(--ink-faded); margin-bottom: 15px; display: block; letter-spacing: 2px;">USERNAME</label>
                    <input type="text" name="username" class="form-control" placeholder="Identify yourself..." required>
                </div>
                <div style="margin-bottom: 50px;">
                    <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 800; color: var(--ink-faded); margin-bottom: 15px; display: block; letter-spacing: 2px;">SECRET PHRASE</label>
                    <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                </div>
                <button type="submit" class="btn btn-primary" style="width: 100%; padding: 20px; font-size: 15px;">Unlock Library</button>
            </form>

            <div style="text-align: center; margin-top: 50px; border-top: 1px solid var(--border-paper); padding-top: 40px;">
                <p style="font-family: 'Libre Baskerville', serif; font-size: 14px; font-style: italic;">
                    New to the Scriptorium? 
                    <a href="/register" class="handwritten" style="color: var(--accent-gold-dark); font-size: 22px; text-decoration: none; margin-left: 10px;">Enroll Now</a>
                </p>
            </div>
        </div>
    </div>
</body>
</html>
