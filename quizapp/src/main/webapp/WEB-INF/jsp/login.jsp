<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Authorize Access - Sacred Archive</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body style="display: flex; align-items: center; justify-content: center; min-height: 100vh;">
    <div class="container" style="max-width: 480px;">
        <div style="text-align: center; margin-bottom: 40px;">
            <svg class="icon-svg" style="width: 60px; height: 60px; color: var(--accent-gold); margin-bottom: 20px;" viewBox="0 0 24 24"><path d="M18 8h-1V6c0-2.76-2.24-5-5-5S7 3.24 7 6v2H6c-1.1 0-2 .9-2 2v10c0 1.1.9 2 2 2h12c1.1 0 2-.9 2-2V10c0-1.1-.9-2-2-2zM9 6c0-1.66 1.34-3 3-3s3 1.34 3 3v2H9V6zm9 14H6V10h12v10zm-6-3c1.1 0 2-.9 2-2s-.9-2-2-2-2 .9-2 2 .9 2 2 2z"/></svg>
            <h1 style="font-size: 34px; color: var(--text-primary); margin-bottom: 10px;">Authorize Entry</h1>
            <p style="color: var(--text-secondary); font-style: italic; font-size: 16px;">"Consult the records only when your heart is pure."</p>
        </div>

        <div class="card" style="padding: 50px;">
            <c:if test="${not empty param.error}">
                <div style="background: rgba(142, 36, 36, 0.05); border: 1px solid var(--error-ruby); color: var(--error-ruby); padding: 15px; border-radius: 8px; margin-bottom: 30px; font-size: 14px; text-align: center; font-family: 'Cinzel', serif; font-weight: 700;">
                    INVALID IDENTIFIER OR CIPHER.
                </div>
            </c:if>
            <c:if test="${param.logout != null}">
                <div style="background: rgba(74, 103, 65, 0.05); border: 1px solid var(--success-leaf); color: var(--success-leaf); padding: 15px; border-radius: 8px; margin-bottom: 30px; font-size: 14px; text-align: center; font-family: 'Cinzel', serif; font-weight: 700;">
                    SESSION CONCLUDED SECURELY.
                </div>
            </c:if>

            <form action="/login" method="post">
                <div style="margin-bottom: 25px;">
                    <label style="display: block; font-family: 'Cinzel', serif; font-size: 11px; font-weight: 700; color: var(--text-secondary); margin-bottom: 10px; letter-spacing: 2px;">IDENTIFIER</label>
                    <input type="text" name="username" class="form-control" placeholder="Unique Designation" required>
                </div>
                <div style="margin-bottom: 35px;">
                    <label style="display: block; font-family: 'Cinzel', serif; font-size: 11px; font-weight: 700; color: var(--text-secondary); margin-bottom: 10px; letter-spacing: 2px;">CIPHER</label>
                    <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                </div>
                <button type="submit" class="btn" style="width: 100%; padding: 18px;">CONSULT ARCHIVES</button>
            </form>

            <div style="text-align: center; margin-top: 40px; border-top: 1px solid var(--border-soft); padding-top: 30px;">
                <p style="color: var(--text-secondary); font-size: 14px;">FIRST TIME SEEKER? <a href="/register" style="color: var(--accent-gold); font-weight: 700; text-decoration: none; border-bottom: 1px solid var(--accent-gold);">ENROLL NOW</a></p>
            </div>
        </div>
    </div>
</body>
</html>
