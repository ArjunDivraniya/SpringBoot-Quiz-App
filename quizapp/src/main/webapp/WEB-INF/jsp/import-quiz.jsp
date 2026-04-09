<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Import Rune Archives - Admin Archive</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body style="display: flex; flex-direction: column; min-height: 100vh;">
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container" style="max-width: 800px; margin-top: 80px; flex-grow: 1;">
        <div style="text-align: center; margin-bottom: 50px;">
            <div class="gold-pulse" style="font-size: 80px; margin-bottom: 20px;">📦</div>
            <h1 class="text-glow" style="font-size: 42px; letter-spacing: 2px;">IMPORT RUNE ARCHIVES</h1>
            <p style="color: var(--text-secondary); font-style: italic; opacity: 0.8;">"Transcribing knowledge from external lightning scrolls into our grand ledger."</p>
        </div>

        <div class="card">
            <form action="/admin/quiz/import" method="post">
                <div style="margin-bottom: 40px;">
                    <label style="display: block; font-family: 'Cinzel', serif; font-weight: 700; margin-bottom: 20px; color: var(--accent-gold); text-align: center; letter-spacing: 4px; font-size: 14px;">ENTER ENCODED JSON DATA</label>
                    <div style="position: relative;">
                        <textarea name="json" class="form-control" rows="14" 
                                  placeholder='[{"title": "Epic Mythology", "description": "...", "questions": [...]}]'
                                  required style="font-family: 'Courier New', monospace; font-size: 14px; background: #0A0704; color: #D4AF37; border: 2px solid var(--border-gold); padding: 30px; line-height: 1.6;"></textarea>
                        <div style="position: absolute; top: 0; left: 0; right: 0; bottom: 0; border: 1px solid rgba(212,175,55,0.05); pointer-events: none;"></div>
                    </div>
                </div>
                
                <div style="display: flex; gap: 20px;">
                    <button type="submit" class="btn btn-primary" style="flex: 2;">◈ COMMENCE TRANSCRIPTION</button>
                    <a href="/admin/dashboard" class="btn" style="flex: 1; background: transparent; color: var(--text-secondary); border: 1px solid rgba(255,255,255,0.1); text-align: center;">BACK</a>
                </div>
            </form>
        </div>
        
        <div class="card" style="margin-top: 60px; background: rgba(0,0,0,0.2); border: 1px dashed var(--accent-gold); padding: 30px;">
            <h3 style="font-size: 16px; margin-bottom: 15px; color: var(--accent-gold); letter-spacing: 2px;">📜 ARCHIVE TRANSLATION GUIDE</h3>
            <p style="font-size: 14px; color: var(--text-secondary); margin: 0; opacity: 0.8; line-height: 1.6;"> 
                Ensure your JSON schema aligns with the Master Ledger specifications. Every manuscript must contain an array of objects, with each object housing exactly four decipherable ciphers (options). 
            </p>
        </div>
    </div>
</body>
</html>
