<%@ page language="java" contentType="text/html; charset=utf-8" %>

<!DOCTYPE html>
<html>
<%@ include file="/WEB-INF/jspf/head.jspf" %>

<body>
    <section class="content-section">
        <div class="content-section__main">
            <div class="content-block--aside">
                <div class="content-block__main">
                    <form class="form" method="get" action="/actions/signup-action.jsp">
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
                                <span>이미 아이디를 가지고 계신가요? </span>
                                <a class="link link--inline" href="/login.jsp">로그인</a>
                            </p>
                        </div>
                        <div class="form__body">
                            <div class="text-input">
                                <label class="label" for="userID">아이디</label>
                                <input class="field" type="text" name="userID" id="userID" placeholder="username"
                                    maxlength="20" required>
                            </div>
                            <div class="text-input">
                                <label class="label" for="userPassword">비밀번호</label>
                                <input class="field" type="password" name="userPassword" id="userPassword"
                                    placeholder="password" maxlength="20" required>
                            </div>
                            <div class="text-input">
                                <label class="label" for="userName">이름</label>
                                <input class="field" type="text" name="userName" id="userName" placeholder="홍길동"
                                    maxlength="20" required>
                            </div>
                            <fieldset class="radio-button-group radio-button-group--horizontal">
                                <legend class="label">성별</legend>
                                <div class="radio-button">
                                    <input type="radio" name="userGender" id="gender_male" value="남자" required>
                                    <label for="gender_male">남</label>
                                </div>
                                <div class="radio-button">
                                    <input type="radio" name="userGender" id="gender_female" value="여자">
                                    <label for="gender_female">여</label>
                                </div>
                            </fieldset>
                            <div class="text-input">
                                <label class="label" for="userEmail">이메일</label>
                                <input class="field" type="email" name="userEmail" id="userEmail"
                                    placeholder="username@example.com" maxlength="20" required>
                            </div>
                        </div>
                        <div class="form__footer">
                            <input class="button button--primary" type="submit" value="계정 만들기">
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </section>
</body>

</html>