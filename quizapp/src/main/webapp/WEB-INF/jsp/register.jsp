<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Enroll - Ancient Library Archive</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body style="display: flex; align-items: center; justify-content: center; min-height: 100vh;">
    <div class="container" style="max-width: 500px;">
        <div style="text-align: center; margin-bottom: 50px;">
            <div class="gold-pulse" style="margin-bottom: 20px;">
                <svg class="icon-svg icon-gold" style="width: 70px; height: 70px;" viewBox="0 0 24 24"><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04c.39-.39.39-1.02 0-1.41l-2.34-2.34c-.39-.39-1.02-.39-1.41 0l-1.83 1.83 3.75 3.75 1.83-1.83z"/></svg>
            </div>
            <h1 class="text-glow" style="font-size: 32px; letter-spacing: 5px;">SCHOLAR ENROLLMENT</h1>
            <p style="color: var(--text-secondary); font-style: italic; font-size: 15px;">"Your journey into the grand ledger begins here."</p>
        </div>

        <div class="card">
            <c:if test="${not empty error}">
                <div class="alert" style="background: rgba(142, 36, 36, 0.1); border: 1px solid var(--error-ruby); color: #FFCDD2; padding: 15px; margin-bottom: 25px; font-size: 14px; text-align: center; font-family: 'Cinzel', serif;">
                    ⚠️ ${error}
                </div>
            </c:if>

            <form action="/register" method="post">
                <div style="margin-bottom: 25px;">
                    <label style="display: block; font-family: 'Cinzel', serif; font-weight: 700; margin-bottom: 12px; font-size: 11px; color: var(--accent-gold); letter-spacing: 2px;">IDENTIFIER (USERNAME)</label>
                    <input type="text" name="username" class="form-control" placeholder="Unique Designation" required>
                </div>
                <div style="margin-bottom: 25px;">
                    <label style="display: block; font-family: 'Cinzel', serif; font-weight: 700; margin-bottom: 12px; font-size: 11px; color: var(--accent-gold); letter-spacing: 2px;">CIPHER (PASSWORD)</label>
                    <input type="password" name="password" class="form-control" placeholder="Keep it secret" required>
                </div>
                <div style="margin-bottom: 35px;">
                    <label style="display: block; font-family: 'Cinzel', serif; font-weight: 700; margin-bottom: 12px; font-size: 11px; color: var(--accent-gold); letter-spacing: 2px;">RANK (ROLE)</label>
                    <select name="role" class="form-control" required style="cursor: pointer;">
                        <option value="USER">📖 KNOWLEDGE SEEKER</option>
                        <option value="ADMIN">📜 ARCHIVE MASTER</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary" style="width: 100%;">ENROLL IN ARCHIVE</button>
            </form>

            <div style="text-align: center; margin-top: 40px; border-top: 1px solid var(--border-gold); padding-top: 30px;">
                <p style="color: var(--text-secondary); font-size: 14px; letter-spacing: 1px;">ALREADY ENROLLED? <a href="/login" style="color: var(--accent-gold); font-weight: 700; text-decoration: none; border-bottom: 1px solid var(--accent-gold);">RETURN TO ENTRY</a></p>
            </div>
        </div>
    </div>
</body>
</html>
