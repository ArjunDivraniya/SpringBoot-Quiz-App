%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar">
    <div class="navbar-container">
        <a href="/user/dashboard" class="navbar-brand">
            <svg class="icon-svg" style="width: 28px; height: 28px; color: var(--accent-gold);" viewBox="0 0 24 24"><path d="M12 3L1 9l11 6 9-4.91V17h2V9L12 3zM5.89 12.55L12 15.88l6.11-3.33c.01-.01.01-.01.01-.02V13h-4v2h4v.13l-6.11 3.32-6.12-3.33v-3.05z"/></svg>
            QUIZMASTER
        </a>
        <div class="nav-links">
            <div class="dropdown">
                <div class="dropdown-toggle" id="userMenuToggle" style="padding: 6px 16px; display: flex; align-items: center; gap: 12px; cursor: pointer; border-radius: 50px; background: rgba(200, 169, 126, 0.1); border: 1px solid var(--border-soft);">
                    <div class="option-badge" style="width: 34px; height: 34px; font-size: 14px; border: 1px solid var(--accent-gold); border-radius: 50%;">
                        ${not empty user ? user.username.substring(0,1).toUpperCase() : 'U'}
                    </div>
                    <span style="font-family: 'Cinzel', serif; font-weight: 700; color: var(--text-primary); font-size: 14px;">${not empty user ? user.username : 'Account'}</span>
                </div>
                <div class="dropdown-menu" id="userMenu">
                    <a href="/user/dashboard" class="dropdown-item">
                        <svg class="icon-svg" viewBox="0 0 24 24"><path d="M10 20v-6h4v6h5v-8h3L12 3 2 12h3v8z"/></svg>
                        Sacred Library
                    </a>
                    <a href="#" class="dropdown-item">
                        <svg class="icon-svg" viewBox="0 0 24 24"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 3c1.66 0 3 1.34 3 3s-1.34 3-3 3-3-1.34-3-3 1.34-3 3-3zm0 14.2c-2.5 0-4.71-1.28-6-3.22.03-1.99 4-3.08 6-3.08 1.99 0 5.97 1.09 6 3.08-1.29 1.94-3.5 3.22-6 3.22z"/></svg>
                        Scholar Profile
                    </a>
                    <div class="dropdown-divider"></div>
                    <a href="/logout" class="dropdown-item" style="color: var(--error-ruby) !important;">
                        <svg class="icon-svg" viewBox="0 0 24 24" style="color: var(--error-ruby);"><path d="M10.09 15.59L11.5 17l5-5-5-5-1.41 1.41L12.67 11H3v2h9.67l-2.58 2.59zM19 3H5c-1.11 0-2 .9-2 2v4h2V5h14v14H5v-4H3v4c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2z"/></svg>
                        Leave Archive
                    </a>
                </div>
            </div>
        </div>
    </div>
</nav>

<script>
    (function() {
        const toggle = document.getElementById('userMenuToggle');
        const menu = document.getElementById('userMenu');
        
        if (toggle && menu) {
            toggle.addEventListener('click', (e) => {
                e.stopPropagation();
                menu.classList.toggle('show');
            });
            
            document.addEventListener('click', (e) => {
                if (!toggle.contains(e.target) && !menu.contains(e.target)) {
                    menu.classList.remove('show');
                }
            });
        }
    })();
</script>
