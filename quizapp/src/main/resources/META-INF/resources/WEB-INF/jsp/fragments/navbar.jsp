<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar">
    <div class="navbar-container">
        <a href="/user/dashboard" class="navbar-brand">
            <svg class="icon-svg" style="width: 32px; height: 32px; color: var(--accent-gold-dark);" viewBox="0 0 24 24"><path d="M12 3L1 9l11 6 9-4.91V17h2V9L12 3zM5.89 12.55L12 15.88l6.11-3.33c.01-.01.01-.01.01-.02V13h-4v2h4v.13l-6.11 3.32-6.12-3.33v-3.05z"/></svg>
            High Scriptorium
        </a>
        <div class="nav-links">
            <div class="dropdown">
                <div class="dropdown-toggle" id="userMenuToggle" style="padding: 8px 18px; display: flex; align-items: center; gap: 12px; cursor: pointer; border: 1px solid var(--border-paper); background: rgba(0,0,0,0.02);">
                    <span class="handwritten" style="font-size: 18px;">${not empty user ? user.username : 'Seeker'}</span>
                    <svg style="width: 14px; height: 14px; opacity: 0.5;" viewBox="0 0 24 24"><path fill="currentColor" d="M7 10l5 5 5-5H7z"/></svg>
                </div>
                <div class="dropdown-menu" id="userMenu">
                    <a href="/user/dashboard" class="dropdown-item">Manuscript Archives</a>
                    <a href="#" class="dropdown-item">Personal Deed</a>
                    <div style="height: 1px; background: var(--border-paper); margin: 8px 0;"></div>
                    <a href="/logout" class="dropdown-item" style="color: var(--wax-red) !important; font-style: italic;">Leave Scriptorium</a>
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
