<%@ page language="java" contentType="text/html; charset=utf-8" %>

<%@ page import="javax.servlet.http.Cookie" %>

<%@ include file="/WEB-INF/jspf/getuserid.jspf" %>

<%
    Boolean isAdmin = false;
    if (userID != null) isAdmin = userID.equals("admin");
%>

<header class="header">
    <a class="skip-to-content" href="#main-content" tabindex="0">Skip to main content</a>
    <a href="/" class="header__logo">
        <picture>
            <source srcset="/assets/brand/logo--white.svg" media="(prefers-color-scheme: dark)" width="97">
            <img src="/assets/brand/logo.svg" alt="HyperJump Express" width="97" height="32">
        </picture>
    </a>
    <nav class="header__navigation">
        <a class="header__menu-item" href="/delivery-tracking.jsp">택배 조회</a>
        <a class="header__menu-item" aria-current="page" href="/reservation.jsp">택배 예약</a>
        <a class="header__menu-item" href="/services.jsp">서비스 안내</a>
        <a class="header__menu-item" href="/bbs.jsp">1:1 문의</a>
    </nav>
    <div class="header__global-bar">
        <a class="header__global-action" href="/admin/backup-restore.jsp">코드 백업 및 복원</a>
        <div class="dropdown">
            <% if (userID == null || "".equals(userID)) { %>
            <button class="header__global-action dropdown-toggle icon-only" data-toggle="dropdown">
                <img class="icon icon--user--avatar icon--20">
            </button>
            <div class="dropdown__menu">
                <a class="header__menu-item" href="/login.jsp">로그인</a>
            </div>
            <% } else { %>
            <button class="header__global-action dropdown-toggle" data-toggle="dropdown">
                <span><%= userID %></span>
                <img class="icon icon--user--avatar icon--20">
            </button>
            <div class="dropdown__menu">
                <% if (isAdmin) { %>
                <a class="header__menu-item dropdown-item" href="/admin/member-info.jsp">회원 정보</a>
                <a class="header__menu-item dropdown-item" href="/admin/payment-history.jsp">결제 내역</a>
                <a class="header__menu-item dropdown-item" href="/admin/server-status.jsp">서버 상태</a>
                <% } %>
                <a class="header__menu-item" href="/actions/logout-action.jsp">로그아웃</a>
            </div>
            <% } %>
        </div>
    </div>
</header>