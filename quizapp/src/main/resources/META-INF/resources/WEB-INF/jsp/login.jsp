<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Authorize Entry - Heritage Manuscripts</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body style="display: flex; align-items: center; justify-content: center; min-height: 100vh; padding: 40px;">
    <div class="container" style="max-width: 580px;">
        <div style="text-align: center; margin-bottom: 40px;">
            <span class="manuscript-badge">Authorized Entry Only</span>
            <h1 class="hero-title">Library Portal</h1>
            <p class="hero-subtitle">"Pen your name to access the wisdom within."</p>
        </div>

        <div class="manuscript-card">
            <c:if test="${not empty param.error}">
                <div style="background: rgba(163, 38, 38, 0.05); border-left: 4px solid var(--wax-red); color: var(--wax-red); padding: 15px; margin-bottom: 30px; font-family: 'Cinzel', serif; font-size: 11px;">
                    ⚠️ ACCESS DENIED: INVALID CREDENTIALS.
                </div>
            </c:if>
            <c:if test="${param.logout != null}">
                <div style="background: rgba(60, 40, 20, 0.05); border-left: 4px solid var(--accent-gold-dark); color: var(--accent-gold-dark); padding: 15px; margin-bottom: 30px; font-family: 'Cinzel', serif; font-size: 11px;">
                    📜 SESSION CONCLUDED SECURELY.
                </div>
            </c:if>

            <form action="/login" method="post">
                <div style="margin-bottom: 30px;">
                    <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 800; color: var(--ink-faded); margin-bottom: 12px; display: block; letter-spacing: 2px;">IDENTIFICATION</label>
                    <input type="text" name="username" class="form-control" placeholder="Enter username..." required>
                </div>
                <div style="margin-bottom: 40px;">
                    <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 800; color: var(--ink-faded); margin-bottom: 12px; display: block; letter-spacing: 2px;">SECRET PHRASE</label>
                    <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                </div>
                <button type="submit" class="btn btn-primary" style="width: 100%;">Unlock Archives</button>
            </form>

            <div style="text-align: center; margin-top: 40px; border-top: 1px solid var(--border-paper); padding-top: 30px;">
                <p style="font-family: 'Libre Baskerville', serif; font-size: 14px; font-style: italic;">
                    New Scribe? 
                    <a href="/register" class="handwritten" style="color: var(--accent-gold-dark); font-size: 20px; text-decoration: none; margin-left: 8px;">Request Entry</a>
                </p>
            </div>
        </div>
    </div>
</body>
</html>
