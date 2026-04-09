<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar">
    <div class="navbar-container">
        <a href="/admin/dashboard" class="navbar-brand ink-title">
            <svg class="icon-svg" style="width: 38px; height: 38px; color: var(--accent-gold-dark);" viewBox="0 0 24 24"><path d="M14 2H6c-1.1 0-1.99.9-1.99 2L4 20c0 1.1.89 2 1.99 2H18c1.1 0 2-.9 2-2V8l-6-6zm2 16H8v-2h8v2zm0-4H8v-2h8v2zm-3-5V3.5L18.5 9H13z"/></svg>
            High Scriptorium
        </a>
        <div class="nav-links">
            <div class="dropdown">
                <div class="dropdown-toggle" id="adminMenuToggle" style="padding: 10px 25px; display: flex; align-items: center; gap: 18px; cursor: pointer; border: 1px solid var(--border-paper); background: rgba(0,0,0,0.03);">
                    <span class="handwritten" style="font-size: 22px; letter-spacing: 0;">Library Master</span>
                    <svg style="width: 18px; height: 18px; opacity: 0.5; color: var(--ink-black);" viewBox="0 0 24 24"><path fill="currentColor" d="M7 10l5 5 5-5H7z"/></svg>
                </div>
                <div class="dropdown-menu" id="adminMenu">
                    <a href="/admin/dashboard" class="dropdown-item">
                        🖋️ Quiz Management
                    </a>
                    <a href="/admin/results" class="dropdown-item">
                        📜 View User Results
                    </a>
                    <div class="dropdown-divider" style="background: var(--border-paper);"></div>
                    <a href="/logout" class="dropdown-item" style="color: var(--wax-red) !important; font-style: italic;">
                        🚪 Exit Library
                    </a>
                </div>
            </div>
        </div>
    </div>
</nav>

<script>
    (function() {
        const toggle = document.getElementById('adminMenuToggle');
        const menu = document.getElementById('adminMenu');
        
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
