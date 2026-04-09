<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Academy Enrollment - Heritage Manuscripts</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body style="display: flex; align-items: center; justify-content: center; min-height: 100vh; padding: 40px;">
    <div class="container" style="max-width: 620px; padding: 0;">
        <div style="text-align: center; margin-bottom: 20px;">
            <span class="badge">Scholarly Enrollment</span>
            <h1 class="ink-title" style="font-size: 48px; margin: 10px 0;">New Admission</h1>
            <p class="handwritten" style="font-size: 24px; opacity: 0.8;">"Begin your ascent through the ranks of knowledge."</p>
        </div>

        <div class="manuscript-card">
            <c:if test="${not empty error}">
                <div style="background: rgba(142, 36, 36, 0.05); border-left: 4px solid var(--wax-red); color: var(--wax-red); padding: 20px; margin-bottom: 40px; font-family: 'Cinzel', serif; font-size: 13px; font-weight: 700;">
                    ⚠️ ENROLLMENT ERROR: ${error}
                </div>
            </c:if>

            <form action="/register" method="post">
                <div style="margin-bottom: 25px;">
                    <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 800; color: var(--ink-faded); margin-bottom: 12px; display: block; letter-spacing: 2px;">UNIQUE IDENTIFIER</label>
                    <input type="text" name="username" class="form-control" placeholder="Choose your designation..." required>
                </div>
                <div style="margin-bottom: 25px;">
                    <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 800; color: var(--ink-faded); margin-bottom: 12px; display: block; letter-spacing: 2px;">SECRET PHRASE</label>
                    <input type="password" name="password" class="form-control" placeholder="A secure key..." required>
                </div>
                <div style="margin-bottom: 45px;">
                    <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 800; color: var(--ink-faded); margin-bottom: 12px; display: block; letter-spacing: 2px;">SCHOLARLY RANK</label>
                    <div style="position: relative;">
                        <select name="role" class="form-control" required style="cursor: pointer; appearance: none; padding-right: 40px;">
                            <option value="USER">🎓 KNOWLEDGE SEEKER</option>
                            <option value="ADMIN">📜 ARCHIVE MASTER</option>
                        </select>
                        <div style="position: absolute; right: 15px; top: 50%; transform: translateY(-50%); pointer-events: none; color: var(--ink-faded);">▼</div>
                    </div>
                </div>
                <button type="submit" class="btn btn-primary" style="width: 100%; padding: 20px; font-size: 15px;">Enroll In Academy</button>
            </form>

            <div style="text-align: center; margin-top: 50px; border-top: 1px solid var(--border-paper); padding-top: 40px;">
                <p style="font-family: 'Libre Baskerville', serif; font-size: 14px; font-style: italic;">
                    Already listed in our records? 
                    <a href="/login" class="handwritten" style="color: var(--accent-gold-dark); font-size: 22px; text-decoration: none; margin-left: 10px;">Return to Entrance</a>
                </p>
            </div>
        </div>
    </div>
</body>
</html>
