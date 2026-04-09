<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<nav class="navbar">
    <div class="navbar-container">
        <a href="/admin/dashboard" class="navbar-brand">
            <svg class="icon-svg" style="width: 28px; height: 28px; color: var(--accent-gold);" viewBox="0 0 24 24"><path d="M14 2H6c-1.1 0-1.99.9-1.99 2L4 20c0 1.1.89 2 1.99 2H18c1.1 0 2-.9 2-2V8l-6-6zm2 16H8v-2h8v2zm0-4H8v-2h8v2zm-3-5V3.5L18.5 9H13z"/></svg>
            ADMIN LEDGER
        </a>
        <div class="nav-links">
            <div class="dropdown">
                <div class="dropdown-toggle" id="adminMenuToggle" style="padding: 6px 16px; display: flex; align-items: center; gap: 12px; cursor: pointer; border-radius: 50px; background: rgba(200, 169, 126, 0.1); border: 1px solid var(--border-soft);">
                    <div class="option-badge" style="width: 34px; height: 34px; font-size: 14px; border: 1px solid var(--accent-gold); border-radius: 50%; background: var(--accent-gold); color: white;">
                        A
                    </div>
                    <span style="font-family: 'Cinzel', serif; font-weight: 700; color: var(--text-primary); font-size: 14px;">Archive Master</span>
                </div>
                <div class="dropdown-menu" id="adminMenu">
                    <a href="/admin/dashboard" class="dropdown-item">
                        <svg class="icon-svg" viewBox="0 0 24 24"><path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-5 14H7v-2h7v2zm3-4H7v-2h10v2zm0-4H7V7h10v2z"/></svg>
                        Ledger Workspace
                    </a>
                    <a href="/admin/results" class="dropdown-item">
                        <svg class="icon-svg" viewBox="0 0 24 24"><path d="M20 2H4c-1.1 0-1.99.9-1.99 2L2 22l4-4h14c1.1 0 2-.9 2-2V4c0-1.1-.9-2-2-2zm-7 12h-2v-2h2v2zm0-4h-2V6h2v4z"/></svg>
                        Stat Records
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
