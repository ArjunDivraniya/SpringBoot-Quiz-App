<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar">
    <div class="navbar-container">
        <a href="/admin/dashboard" class="navbar-brand">
            <svg class="icon-svg" style="width: 32px; height: 32px; color: var(--accent-gold-dark);" viewBox="0 0 24 24"><path d="M14 2H6c-1.1 0-1.99.9-1.99 2L4 20c0 1.1.89 2 1.99 2H18c1.1 0 2-.9 2-2V8l-6-6zm2 16H8v-2h8v2zm0-4H8v-2h8v2zm-3-5V3.5L18.5 9H13z"/></svg>
            High Scriptorium
        </a>
        <div class="nav-links">
            <div class="dropdown">
                <div class="dropdown-toggle" id="adminMenuToggle" style="padding: 8px 18px; display: flex; align-items: center; gap: 12px; cursor: pointer; border: 1px solid var(--border-paper); background: rgba(0,0,0,0.02);">
                    <span class="handwritten" style="font-size: 18px;">Library Master</span>
                    <svg style="width: 14px; height: 14px; opacity: 0.5;" viewBox="0 0 24 24"><path fill="currentColor" d="M7 10l5 5 5-5H7z"/></svg>
                </div>
                <div class="dropdown-menu" id="adminMenu">
                    <a href="/admin/dashboard" class="dropdown-item">Archive Management</a>
                    <a href="/admin/results" class="dropdown-item">Seeker Progress</a>
                    <div style="height: 1px; background: var(--border-paper); margin: 8px 0;"></div>
                    <a href="/logout" class="dropdown-item" style="color: var(--wax-red) !important; font-style: italic;">Leave Library</a>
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
