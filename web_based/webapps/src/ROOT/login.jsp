<%@ page language="java" contentType="text/html; charset=utf-8" %>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <section class="content-section">
        <div class="content-section__main">
            <div class="content-block--aside">
                <div class="content-block__main">
                    <form class="form" method="get" action="/actions/login-action.jsp">
                        <div class="form__header">
                            <h2 class="mb-9"><a href="/">
                                    <picture>
                                        <source srcset="/assets/brand/logo--white.svg"
                                            media="(prefers-color-scheme: dark)" width="97">
                                        <img src="/assets/brand/logo.svg" alt="HyperJump Express" width="97"
                                            height="32">
                                    </picture>
                                </a></h2>
                            <h3 class="form__heading">로그인</h3>
                            <p class="form__copy">
                                <span>아이디가 없나요? </span>
                                <a class="link link--inline" href="/signup.jsp">계정 만들기</a>
                            </p>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="userID">아이디</label>
                                <input class="field" type="text" name="userID" id="userID" placeholder="username"
                                    maxlength="20" required autofocus>
                            </div>
                            <div class="text-input">
                                <label class="label" for="userPassword">비밀번호</label>
                                <input class="field" type="password" name="userPassword" id="userPassword"
                                    placeholder="password" maxlength="20" required>
                            </div>
                        </div>
                        <div class="form__footer">
                            <input class="button button--primary" type="submit" value="로그인">
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </section>
</body>

</html>