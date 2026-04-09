<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Import Manuscript - Archive Master</title>
    <link rel="stylesheet" href="/css/styles.css">
    <style>
        .code-chamber {
            background: rgba(43, 30, 18, 0.05);
            color: var(--ink-black);
            font-family: 'Courier New', Courier, monospace;
            padding: 40px;
            border: 1px dashed var(--border-paper);
            width: 100%;
            height: 450px;
            font-size: 15px;
            line-height: 1.6;
            resize: vertical;
            outline: none;
        }
        .code-chamber:focus {
            background: rgba(0,0,0,0.08);
        }
        .scroll-note {
            background: rgba(0,0,0,0.03);
            padding: 30px;
            border-left: 4px solid var(--accent-gold-dark);
            margin-bottom: 40px;
            font-style: italic;
        }
    </style>
</head>
<body>
    <jsp:include page="fragments/admin-navbar.jsp" />

    <div class="container" style="max-width: 1000px; margin-top: 40px;">
        <div class="manuscript-card" style="padding: 80px;">
            <header style="margin-bottom: 60px; text-align: center;">
                <span class="badge">Digital Transcription</span>
                <h1 class="ink-title" style="font-size: 42px; margin: 15px 0;">Import Sacred Record</h1>
                <p class="handwritten" style="font-size: 24px; opacity: 0.85;">"Translate the digital whispers into permanent archive entries."</p>
                <div style="width: 100px; height: 1px; background: var(--border-paper); margin: 30px auto;"></div>
            </header>

            <div class="scroll-note">
                <span style="font-family: 'Cinzel', serif; font-weight: 700; color: var(--ink-black); letter-spacing: 1px; display: block; margin-bottom: 5px;">LEDGER PROTOCOL:</span>
                "Ensure your digital script adheres to the standard schema (Title, Description, and Inquiry Index) before attempting to chronicle."
            </div>

            <form action="/admin/quiz/import" method="post">
                <div style="margin-bottom: 50px;">
                    <label style="font-family: 'Cinzel', serif; font-size: 11px; font-weight: 900; color: var(--ink-faded); margin-bottom: 15px; display: block; letter-spacing: 2px;">JSON SCRIPT CONTENT</label>
                    <textarea name="jsonContent" class="code-chamber" placeholder='{ "title": "Sacred Path", "description": "Knowledge test", "questions": [...] }' required></textarea>
                </div>

                <div style="display: flex; gap: 30px;">
                    <a href="/admin/dashboard" class="btn" style="flex: 1; background: rgba(0,0,0,0.03); border: 1px solid var(--border-paper); text-align: center; text-decoration: none;">Abandon Import</a>
                    <button type="submit" class="btn btn-primary" style="flex: 2;">Transcribe Record</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
