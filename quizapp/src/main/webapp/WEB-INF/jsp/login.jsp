<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Online Quiz System</title>
    <link rel="stylesheet" href="/css/styles.css">
</head>
<body>
    <div class="container" style="max-width: 450px; margin-top: 80px;">
        <div style="text-align: center; margin-bottom: 40px;">
            <div style="background: var(--primary-gradient); width: 80px; height: 80px; border-radius: 24px; display: inline-flex; align-items: center; justify-content: center; font-size: 40px; color: white; margin-bottom: 24px; box-shadow: var(--shadow-medium);">
                ⚡
            </div>
            <h1 style="font-size: 36px; margin-bottom: 8px; letter-spacing: -1.5px;">Welcome Back</h1>
            <p style="color: var(--text-secondary); font-size: 16px;">Ready to test your knowledge?</p>
        </div>

        <div class="card" style="padding: 40px;">
            <c:if test="${not empty param.error}">
                <div class="alert alert-danger" style="margin-bottom: 24px;">
                    <span>⚠️ Invalid username or password.</span>
                </div>
            </c:if>
            <c:if test="${param.logout != null}">
                <div class="alert alert-success" style="margin-bottom: 24px;">
                    <span>🚪 You have been logged out.</span>
                </div>
            </c:if>
            <c:if test="${param.success != null}">
                <div class="alert alert-success" style="margin-bottom: 24px;">
                    <span>✅ Registration successful! Please login.</span>
                </div>
            </c:if>

            <form action="/login" method="post">
                <div style="margin-bottom: 20px;">
                    <label style="display: block; font-weight: 700; margin-bottom: 8px; font-size: 14px; color: var(--text-secondary);">Username</label>
                    <input type="text" name="username" class="form-control" placeholder="Enter your username" required>
                </div>
                <div style="margin-bottom: 30px;">
                    <label style="display: block; font-weight: 700; margin-bottom: 8px; font-size: 14px; color: var(--text-secondary);">Password</label>
                    <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                </div>
                <button type="submit" class="btn btn-primary" style="width: 100%; padding: 16px;">Sign In to Dashboard</button>
            </form>

            <div style="text-align: center; margin-top: 32px; border-top: 1px solid #EEE9E5; pt: 24px;">
                <p style="color: var(--text-secondary); margin-top: 24px;">Don't have an account? <a href="/register" style="color: var(--primary-color); font-weight: 700; text-decoration: none;">Create One →</a></p>
            </div>
        </div>
    </div>
</body>
</html>
